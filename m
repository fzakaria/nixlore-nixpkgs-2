From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Wed, 11 Jan 2023 19:57:52 +0000
Message-ID: <209733.rc1067403830@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1066456713@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1066456713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1067403830
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qdmr.nix b/nixos/modules/programs/qdmr.nix
> @@ -0,0 +1,29 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

Either version is fine, IMO. Just don't do `with lib;`.
