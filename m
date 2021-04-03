From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: add bigquery-grafana plugin
Date: Sat, 03 Apr 2021 19:29:57 +0000
Message-ID: <118405.rc606701647@nixpkgs.nixlore.dev>
In-Reply-To: <118405.r627481328@nixpkgs.nixlore.dev>
References: <118405@nixpkgs.nixlore.dev> <118405.r627481328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118405#discussion_r606701647
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/bigquery-grafana/default.nix b/pkgs/servers/monitoring/grafana/plugins/bigquery-grafana/default.nix
> @@ -0,0 +1,13 @@
> +{ grafanaPlugin, lib }:
> +
> +grafanaPlugin rec {
> +  pname = "doitintl-bigquery-datasource";

I would prefer if the pname and the attribute name match - can you change the attribute name to be "doitintl-bigquery-datasource" (and rename the directory)?
