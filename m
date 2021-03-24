From: "jbeich" <jbeich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Wed, 24 Mar 2021 10:25:46 +0000
Message-ID: <116544.rc600349557@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.f7aa41d98c87@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.f7aa41d98c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r600349557
X-GitHub-Login: jbeich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/labwc/default.nix b/pkgs/applications/window-managers/labwc/default.nix
> @@ -25,11 +27,11 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "johanmalm";
>      repo = pname;
> -    rev = "4a8fcf5c6d0b730b1e2e17e544ce7d7d3c72cd13";
> -    sha256 = "g1ba8dchUN393eis0VAu1bIjQfthDGLaSijSavz4lfU=";
> +    rev = "fddeb74527e5b860d9c1a91a237d390041c758b6";

Don't you need to bump `version` from `unstable-2021-02-06` to `unstable-2021-03-15` as well?
Alternatively, consider using `0.1.0` tag then applying https://github.com/johanmalm/labwc/pull/26.
