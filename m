From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberchef: init at 9.37.3
Date: Sat, 14 May 2022 08:35:50 +0000
Message-ID: <168222.rc872952271@nixpkgs.nixlore.dev>
In-Reply-To: <168222.patch.4f25fc9836d3@nixpkgs.nixlore.dev>
References: <168222@nixpkgs.nixlore.dev> <168222.patch.4f25fc9836d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168222#discussion_r872952271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cyberchef/default.nix b/pkgs/tools/misc/cyberchef/default.nix
> @@ -0,0 +1,77 @@
> +{ lib, pkgs, fetchFromGitHub, stdenv, ... }:
> +

Don't use pkgs as an input.
