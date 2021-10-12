From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.functor-combinators: unbreak
Date: Tue, 12 Oct 2021 06:03:59 +0000
Message-ID: <141278.rc726786342@nixpkgs.nixlore.dev>
In-Reply-To: <141278.rc726627687@nixpkgs.nixlore.dev>
References: <141278@nixpkgs.nixlore.dev> <141278.rc726627687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141278#discussion_r726786342
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -98850,7 +98850,6 @@ self: {
>         description = "Tools for functor combinator-based program design";
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;

Thanks for the explanation, I looked at an older unbreak commit from the git-log and saw the removed line in hackage-packages... So it was more cargo-culting :sweat_smile:
