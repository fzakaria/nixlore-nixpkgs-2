From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: init at 4.105
Date: Fri, 04 Sep 2020 20:24:24 +0000
Message-ID: <96860.rc483829894@nixpkgs.nixlore.dev>
In-Reply-To: <96860.patch.c8269362b0ea@nixpkgs.nixlore.dev>
References: <96860@nixpkgs.nixlore.dev> <96860.patch.c8269362b0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96860#discussion_r483829894
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vollkorn/default.nix b/pkgs/data/fonts/vollkorn/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchzip }:

```suggestion
{ lib, fetchzip }:
```
