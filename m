From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] I8kutils: init at c993fb1da1bba5c2cd2860c1aa6c3916b4de77e4
Date: Sat, 21 Aug 2021 03:05:10 +0000
Message-ID: <132337.rc693293690@nixpkgs.nixlore.dev>
In-Reply-To: <132337.patch.3b9f05220bd6@nixpkgs.nixlore.dev>
References: <132337@nixpkgs.nixlore.dev> <132337.patch.3b9f05220bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132337#discussion_r693293690
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/i8kutils/default.nix b/pkgs/os-specific/linux/i8kutils/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchFromGitHub, tcl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "i8kutils";
> +  version = "c993fb1da1bba5c2cd2860c1aa6c3916b4de77e4";

use date-based version please, if they don't have releases/tags
```suggestion
  version = "unstable-2021-03-30";
```
