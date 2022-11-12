From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fzf: init module
Date: Sat, 12 Nov 2022 22:49:25 +0000
Message-ID: <200752.rc1020815324@nixpkgs.nixlore.dev>
In-Reply-To: <200752.patch.123cdd499040@nixpkgs.nixlore.dev>
References: <200752@nixpkgs.nixlore.dev> <200752.patch.123cdd499040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200752#discussion_r1020815324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -38,22 +45,19 @@ buildGoModule rec {
> [...]
> +    #Install shell integrations
> +    install -D shell/* -t $out/share/fzf/
> +    install -D shell/key-bindings.fish $out/share/fish/vendor_functions.d/fzf_key_bindings.fish
> +    mkdir -p $out/share/fish/vendor_conf.d
> +    echo fzf_key_bindings > $out/share/fish/vendor_conf.d/load-fzf-key-bindings.fish
> 
> -    cp -R shell $out/share/fzf
>      cat <<SCRIPT > $out/bin/fzf-share

We should add someting that this is deprecated.
