From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hunspell support for Central Thai (th-TH)
Date: Mon, 20 Dec 2021 16:28:44 +0000
Message-ID: <148582.rc772504877@nixpkgs.nixlore.dev>
In-Reply-To: <148582.patch.30255e685b14@nixpkgs.nixlore.dev>
References: <148582@nixpkgs.nixlore.dev> <148582.patch.30255e685b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148582#discussion_r772504877
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -821,4 +823,27 @@ in rec {
> [...]
> +      owner = "SyafiqHadzir";
> +      repo = "Hunspell-TH";
> +      rev = "f119e58e5f6954965d6abd683e7d4c4b9be2684f";
> +      sha256 = "sha256-hwqKvuLxbtzxfyQ5YhC/sdb3QQwxCfzgDOHeatxDjxM=";
> +    };
> +    meta = with lib; {
> +      description = "Hunspell dictionary for Central Thai (Thailand)";
> +      homepage = "https://hunspell-th.syafiqhadzir.dev";

are you sure this url is ok? I get cloudflare Invalid SSL certificate error when trying to visit it.
