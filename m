From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gps3: 0.33.3 -> unstable-2017-11-01
Date: Mon, 11 Sep 2023 14:06:53 +0000
Message-ID: <254492.rc1321613930@nixpkgs.nixlore.dev>
In-Reply-To: <254492.patch.0cc35e3eac14@nixpkgs.nixlore.dev>
References: <254492@nixpkgs.nixlore.dev> <254492.patch.0cc35e3eac14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254492#discussion_r1321613930
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gps3/default.nix b/pkgs/development/python-modules/gps3/default.nix
> @@ -5,13 +5,13 @@
>  
>  buildPythonPackage rec {
>    pname = "gps3";
> -  version = "0.33.3";
> +  version = "2017-11-01";

```suggestion
  version = "unstable-2017-11-01";
```
please add a prefix.
