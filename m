From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.airtouch4pyapi: make compatible with Home Assistant
Date: Sun, 22 May 2022 22:51:00 +0000
Message-ID: <174056.rc878936779@nixpkgs.nixlore.dev>
In-Reply-To: <174056.rc878936508@nixpkgs.nixlore.dev>
References: <174056@nixpkgs.nixlore.dev> <174056.rc878936508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174056#discussion_r878936779
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airtouch4pyapi/default.nix b/pkgs/development/python-modules/airtouch4pyapi/default.nix
> @@ -16,8 +16,8 @@ buildPythonPackage rec {
>      owner = "LonePurpleWolf";
>      repo = pname;
>      # https://github.com/LonePurpleWolf/airtouch4pyapi/issues/5
> -    rev = "34783888846783c058fe79cec16feda45504f701";
> -    sha256 = "17c7fm72p085pg9msvsfdggbskvm12a6jlb5bw1cndrqsqcrxywx";
> +    rev = "5b5d91fad63495c83422e7a850897946ac95b25d";
> +    hash = "sha256-lhKFsXbyEgx8+0h37kunV3IYZwcHGJCyFElzgxH/iZE=";

We can, but is that really so much better given that we're already fetching a random commit (which happens to be HEAD right now)?
