From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libutp: init at unstable-2018-05-15
Date: Sat, 24 Apr 2021 11:44:09 +0000
Message-ID: <120512.rc619648647@nixpkgs.nixlore.dev>
In-Reply-To: <120512.patch.a5ff7eed5477@nixpkgs.nixlore.dev>
References: <120512@nixpkgs.nixlore.dev> <120512.patch.a5ff7eed5477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120512#discussion_r619648647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libutp";
> +  version = "0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "transmission";
> +    repo = "${pname}";
> +    rev = "fda9f4b3db97ccb243fcbed2ce280eb4135d705b";

https://github.com/bittorrent/libutp/issues/129

Also I think we want to fetch the latest commit here 2b364cbb0650bdab64a5de2abb4518f9f228ec44.
