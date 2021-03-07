From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maelstrom: init at 3.0.7
Date: Sun, 07 Mar 2021 09:11:12 +0000
Message-ID: <114179.rc588998676@nixpkgs.nixlore.dev>
In-Reply-To: <114179.patch.a1a446c628c5@nixpkgs.nixlore.dev>
References: <114179@nixpkgs.nixlore.dev> <114179.patch.a1a446c628c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114179#discussion_r588998676
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maelstrom/default.nix b/pkgs/games/maelstrom/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchurl, makeDesktopItem, SDL2, SDL2_net }:
> +
> +stdenv.mkDerivation rec {
> +  name = "maelstrom";

```suggestion
  pname = "maelstrom";
```
