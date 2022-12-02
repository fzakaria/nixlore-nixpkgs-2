From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgrest: 9.0.1 -> 10.1.1
Date: Fri, 02 Dec 2022 14:48:30 +0000
Message-ID: <204112.rc1038217341@nixpkgs.nixlore.dev>
In-Reply-To: <204112.patch.70b7557578ae@nixpkgs.nixlore.dev>
References: <204112@nixpkgs.nixlore.dev> <204112.patch.70b7557578ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204112#discussion_r1038217341
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2313,4 +2312,15 @@ self: super: {
>    # multiple bounds too strict
>    co-log-polysemy = doJailbreak super.co-log-polysemy;
>    co-log-polysemy-formatting = doJailbreak super.co-log-polysemy-formatting;
> +
> +  # 2022-12-02: Needs newer postgrest package

Can you link this issue in the comment: https://github.com/PostgREST/postgrest/issues/2275? This getting fixed would allow us to stop tracking the source manually.

Also please explain why `doJailbreak` and `doCheck` are needed – for the former opening an issue with upstream usually makes sense as well.
