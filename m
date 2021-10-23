From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_2_7, ruby_3_0: use latest bison, not outdated bison_3_5
Date: Sat, 23 Oct 2021 07:59:14 +0000
Message-ID: <142598.rc734939899@nixpkgs.nixlore.dev>
In-Reply-To: <142598.rc734910566@nixpkgs.nixlore.dev>
References: <142598@nixpkgs.nixlore.dev> <142598.rc734910566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142598#discussion_r734939899
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13502,7 +13502,6 @@ with pkgs;
>      inherit (darwin) libiconv libobjc libunwind;
>      inherit (darwin.apple_sdk.frameworks) Foundation;
>      autoreconfHook = buildPackages.autoreconfHook269;

Sounds good! Tested locally for both ruby versions.

Had to merge your change in manually as github was complaining about permanently outdated diff state.
