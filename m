From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyleds: init at unstable-2021-04-08
Date: Fri, 24 Mar 2023 15:38:28 +0000
Message-ID: <222744.rc1147756250@nixpkgs.nixlore.dev>
In-Reply-To: <222744.rc1147578196@nixpkgs.nixlore.dev>
References: <222744@nixpkgs.nixlore.dev> <222744.rc1147578196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222744#discussion_r1147756250
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keyleds/default.nix b/pkgs/applications/misc/keyleds/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "keyleds";
> +  version = "2022-07-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "NicBOMB";

> I think both are stalled... cc @NicBOMB

I was hoping to contribute directly to keyleds, but it seems @spectras has not been on github for over a year. Consider the original maintainer unreachable.

On my code, I'm glad you're considering my patches. I also added a missing feature in an unreleased commit, however I got rid of the logitech keyboard I was using this with, so I won't be able to test my own changes from now on. Since I won't be maintaining keyledsd myself and recommend qmk compatible devices instead, only the changes in that PR are ready for release.
