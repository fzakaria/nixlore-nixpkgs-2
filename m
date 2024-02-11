From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Sun, 11 Feb 2024 15:47:06 +0000
Message-ID: <239916.rc1485618075@nixpkgs.nixlore.dev>
In-Reply-To: <239916.rc1242211288@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.rc1242211288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1485618075
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,422 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

> How is this not needed? If I stake it out, I'll have to add lib. to every mkOption, don't I?

Yes.
