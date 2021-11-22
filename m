From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bloomrpc: init at 1.5.3
Date: Mon, 22 Nov 2021 15:46:28 +0000
Message-ID: <120292.rc754404638@nixpkgs.nixlore.dev>
In-Reply-To: <120292.rc754393921@nixpkgs.nixlore.dev>
References: <120292@nixpkgs.nixlore.dev> <120292.rc754393921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120292#discussion_r754404638
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bloomrpc/default.nix b/pkgs/development/web/bloomrpc/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, fetchurl, appimageTools, pkgs }:
> +
> +let
> +  pname = "bloomrpc";
> +  version = "1.5.3";
> +  name = "${pname}-${version}";

did it
