From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oddjob: init at 0.34.7
Date: Thu, 06 Jul 2023 23:17:33 +0000
Message-ID: <241974.rc1255014770@nixpkgs.nixlore.dev>
In-Reply-To: <241974.r1517451061@nixpkgs.nixlore.dev>
References: <241974@nixpkgs.nixlore.dev> <241974.r1517451061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241974#discussion_r1255014770
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/oddjobd.nix b/nixos/modules/services/admin/oddjobd.nix
> @@ -0,0 +1,40 @@
> [...]
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable the oddjob service which allows scheduling jobs over DBUS.
> +      '';
> +    };
> +    package = mkOption {

use `lib.mkPackageOption`.
