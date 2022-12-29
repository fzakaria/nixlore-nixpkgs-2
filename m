From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylish: init at unstable-2022-12-05
Date: Thu, 29 Dec 2022 12:48:28 +0000
Message-ID: <208224.rc1058933848@nixpkgs.nixlore.dev>
In-Reply-To: <208224.patch.e772351a7267@nixpkgs.nixlore.dev>
References: <208224@nixpkgs.nixlore.dev> <208224.patch.e772351a7267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208224#discussion_r1058933848
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stylish/default.nix b/pkgs/applications/misc/stylish/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "stylish";
> +  version = "0.0.1";

If the upstream has no tags

https://github.com/thevinter/styli.sh/tags

use `version = unstable-YYYY-MM-DD;` where the date is the date of the commit you are using at the src.rev below.
