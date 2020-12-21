From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] haskellPackages.gitit: jailbreak to unbreak gitit
Date: Mon, 21 Dec 2020 13:11:18 +0000
Message-ID: <107310.rc546697210@nixpkgs.nixlore.dev>
In-Reply-To: <107310.rc546687218@nixpkgs.nixlore.dev>
References: <107310@nixpkgs.nixlore.dev> <107310.rc546687218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107310#discussion_r546697210
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -102752,7 +102752,7 @@ self: {
>         description = "Wiki using happstack, git or darcs, and pandoc";
>         license = "GPL";
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;
> +       jailbreak = true;

Thanks, that makes much more sense! Should be good now.
