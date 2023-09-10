From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 09:28:43 +0000
Message-ID: <254359.rc1320732901@nixpkgs.nixlore.dev>
In-Reply-To: <254359.rc1320731430@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev> <254359.rc1320731430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359#discussion_r1320732901
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/howdy/default.nix b/pkgs/tools/system/howdy/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    installShellCompletion --bash $out/usr/share/bash-completion/completions/${finalAttrs.pname}
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    mkdir $out/bin
> +    mv $out/lib/security/${finalAttrs.pname}/* $out/bin/

fixed in https://github.com/NixOS/nixpkgs/pull/254359/commits/425ff1d827ff6c907684bf3451aa3fb69215491f
