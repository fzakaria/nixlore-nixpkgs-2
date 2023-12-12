From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 14:46:20 +0000
Message-ID: <232490.rc1424104528@nixpkgs.nixlore.dev>
In-Reply-To: <232490.patch.31fe2d41d586@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.patch.31fe2d41d586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1424104528
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix
> @@ -0,0 +1,15 @@
> +{ grafanaPlugin }:

`lib` is missing here, which leads to a failing eval.
