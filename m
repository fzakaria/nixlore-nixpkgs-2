From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: init at 0.14.0
Date: Wed, 11 Aug 2021 12:02:53 +0000
Message-ID: <133224.rc686763111@nixpkgs.nixlore.dev>
In-Reply-To: <133224.rc685045669@nixpkgs.nixlore.dev>
References: <133224@nixpkgs.nixlore.dev> <133224.rc685045669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133224#discussion_r686763111
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sherlock/default.nix b/pkgs/tools/security/sherlock/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [ pyenv makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    mkdir -p $out/bin/resources
> +    cp ./sherlock/*.py $out/bin/
> +    cp --recursive ./sherlock/resources/ $out/bin/

patch added.
