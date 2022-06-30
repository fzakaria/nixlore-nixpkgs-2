From: "0xd61" <0xd61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Thu, 30 Jun 2022 01:51:39 +0000
Message-ID: <179500.rc910537476@nixpkgs.nixlore.dev>
In-Reply-To: <179500.rc909135313@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.rc909135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r910537476
X-GitHub-Login: 0xd61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    if [ ! -z "$extensionFolder" ]; then
> +      echo adding extensions from $extensionFolder;
> +      cp -r "$extensionFolder"/* .
> +    fi
> +  '';
> +
> +  patchPhase = ''
> +    echo #!/usr/bin/env bash > build.sh

I replaced the sed with a patchfile. Or did you mean I should rewite the whole build.sh file?
