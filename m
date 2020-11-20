From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: unbreak
Date: Fri, 20 Nov 2020 00:47:13 +0000
Message-ID: <104273.rc527318036@nixpkgs.nixlore.dev>
In-Reply-To: <104273.patch.b6f17bfc11a0@nixpkgs.nixlore.dev>
References: <104273@nixpkgs.nixlore.dev> <104273.patch.b6f17bfc11a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104273#discussion_r527318036
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -112530,7 +112530,6 @@ self: {
>         description = "A static website compiler library";
>         license = stdenv.lib.licenses.bsd3;
>         hydraPlatforms = stdenv.lib.platforms.none;

@vaibhavsagar Could you send a follow-up PR removing this `hydraPlatforms =` line as well?  If you don't remove this, then Hydra won't build and distribute `haskellPackages.hakyll`.
