From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Mon, 14 Jun 2021 17:27:05 +0000
Message-ID: <123896.rc651139893@nixpkgs.nixlore.dev>
In-Reply-To: <123896.rc651041787@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.rc651041787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r651139893
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -0,0 +1,239 @@
> +{ config, lib, pkgs, ... }:

Added an upstream PR catching these errors and setting a non-zero exit code. Also added that change as a temporary patch to the mjolnir package.
