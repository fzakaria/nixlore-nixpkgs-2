From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 14:50:11 +0000
Message-ID: <232490.rc1424110537@nixpkgs.nixlore.dev>
In-Reply-To: <232490.patch.31fe2d41d586@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.patch.31fe2d41d586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1424110537
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix
> @@ -0,0 +1,15 @@
> +{ lib, grafanaPlugin }:
> +
> +grafanaPlugin rec {
> +  pname = "netsage-sankey-panel";
> +  version = "1.1.1";
> +  zipHash = "sha256-cPBB9ksKhgnWbbo0C/vRHzsWk9Sh1hyh6h0AgwqaNKb=";

```
[ERROR]   stderr) error: hash mismatch in fixed-output derivation '/nix/store/1srq5dj1vzi7w6gimsiqc6i4wxz2skqf-netsage-sankey-panel-1.1.1.zip.drv':
[ERROR]   stderr)          specified: sha256-cPBB9ksKhgnWbbo0C/vRHzsWk9Sh1hyh6h0AgwqaNKY=
[ERROR]   stderr)             got:    sha256-WmXcIsV6jP2Z53qbqsEAElQI+VzoJFaVU8ib91+ZYM8=
```
