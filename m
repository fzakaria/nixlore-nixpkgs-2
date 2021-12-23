From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hunspell support for Central Thai (th-TH)
Date: Thu, 23 Dec 2021 10:26:53 +0000
Message-ID: <148582.rc774472731@nixpkgs.nixlore.dev>
In-Reply-To: <148582.rc772504877@nixpkgs.nixlore.dev>
References: <148582@nixpkgs.nixlore.dev> <148582.rc772504877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148582#discussion_r774472731
X-GitHub-Login: toastal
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

I think I agree. The author got back and said it _might_ be up in January, but it's unreasonable to ask that of someone and probably isn't that relevant versus the straight source. Updated.
