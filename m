From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: `pihole-exporter` NixOS module
Date: Mon, 06 Feb 2023 01:40:02 +0000
Message-ID: <214809.rc1096870608@nixpkgs.nixlore.dev>
In-Reply-To: <214809.patch.4e7f20ade9b0@nixpkgs.nixlore.dev>
References: <214809@nixpkgs.nixlore.dev> <214809.patch.4e7f20ade9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214809#discussion_r1096870608
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
> @@ -16,14 +16,6 @@ in
>          pi-hole API token which can be used instead of a password
>        '';
>      };
> -    interval = mkOption {

Use `lib.mkRemovedOptionModule` to mark the removal.
