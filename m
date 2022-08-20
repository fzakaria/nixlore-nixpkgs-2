From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bitstring: fix unit tests
Date: Sat, 20 Aug 2022 07:54:35 +0000
Message-ID: <187531.rc950665267@nixpkgs.nixlore.dev>
In-Reply-To: <187531.patch.c37f44b755d9@nixpkgs.nixlore.dev>
References: <187531@nixpkgs.nixlore.dev> <187531.patch.c37f44b755d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187531#discussion_r950665267
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitstring/default.nix b/pkgs/development/python-modules/bitstring/default.nix
> @@ -12,11 +13,23 @@ buildPythonPackage rec {
>      owner = "scott-griffiths";
>      repo = pname;
>      rev = "bitstring-${version}";
> -    sha256 = "0y2kcq58psvl038r6dhahhlhp1wjgr5zsms45wyz1naq6ri8x9qa";
> +    hash = "sha256-CqeOYjZY2fA9L0RX/Ut+kocLKYQKNpPRAHTriwpmU3g=";

Updating the source hash is off-topic. Remove?
