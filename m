From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: `pihole-exporter` NixOS module
Date: Mon, 06 Feb 2023 08:15:04 +0000
Message-ID: <214809.rc1097058555@nixpkgs.nixlore.dev>
In-Reply-To: <214809.rc1096870608@nixpkgs.nixlore.dev>
References: <214809@nixpkgs.nixlore.dev> <214809.rc1096870608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214809#discussion_r1097058555
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
> @@ -16,14 +16,6 @@ in
>          pi-hole API token which can be used instead of a password
>        '';
>      };
> -    interval = mkOption {

Fixed both, thanks for letting me know about that, I've learned something new.
