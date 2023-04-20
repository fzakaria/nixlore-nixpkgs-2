From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Thu, 20 Apr 2023 12:31:27 +0000
Message-ID: <184586.rc1172518974@nixpkgs.nixlore.dev>
In-Reply-To: <184586.rc1155180074@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.rc1155180074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r1172518974
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,377 @@
> [...]
> +          ProtectSystem = "strict";
> +          RemoveIPC = true;
> +          RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
> +          RestrictNamespaces = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = "~@clock @cpu-emulation @debug @mount @obsolete @reboot @swap @privileged @resources";

Removed it just to be sure.
