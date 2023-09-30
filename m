From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.typerep-map: Fix build
Date: Sat, 30 Sep 2023 21:21:34 +0000
Message-ID: <258206.rc1342010068@nixpkgs.nixlore.dev>
In-Reply-To: <258206.rc1342009882@nixpkgs.nixlore.dev>
References: <258206@nixpkgs.nixlore.dev> <258206.rc1342009882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258206#discussion_r1342010068
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -306619,7 +306619,6 @@ self: {
>         description = "Efficient implementation of a dependent map with types as keys";
>         license = lib.licenses.mpl20;
>         hydraPlatforms = lib.platforms.none;

Hmm, I'm not sure why, but GitHub isn't letting me commit this change from from the UI.  @mpscholten could you commit this as well?
