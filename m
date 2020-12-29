From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: init at 4.105
Date: Tue, 29 Dec 2020 03:29:31 +0000
Message-ID: <96860.rc549555167@nixpkgs.nixlore.dev>
In-Reply-To: <96860.patch.c8269362b0ea@nixpkgs.nixlore.dev>
References: <96860@nixpkgs.nixlore.dev> <96860.patch.c8269362b0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96860#discussion_r549555167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vollkorn/default.nix b/pkgs/data/fonts/vollkorn/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchzip }:
> +
> +let
> +  version = "4.105";
> +in fetchzip {
> +  name = "vollkorn-${version}";

```suggestion

in fetchzip rec {
  pname = "vollkorn";
  version = "4.105";
```
