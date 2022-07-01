From: "0xd61" <0xd61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Fri, 01 Jul 2022 11:54:57 +0000
Message-ID: <179500.rc911895273@nixpkgs.nixlore.dev>
In-Reply-To: <179500.rc911579319@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.rc911579319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r911895273
X-GitHub-Login: 0xd61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    if [ ! -z "$extensionFolder" ]; then
> +      echo adding extensions from $extensionFolder;
> +      cp -r "$extensionFolder"/* .
> +    fi
> +  '';
> +
> +  patches = ./build-use-optional-freetype-with-pkg-config.patch;

done
