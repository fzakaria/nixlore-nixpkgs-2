From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: add bigquery-grafana plugin
Date: Sun, 04 Apr 2021 12:52:16 +0000
Message-ID: <118405.rc606797656@nixpkgs.nixlore.dev>
In-Reply-To: <118405.patch.127b4d13deab@nixpkgs.nixlore.dev>
References: <118405@nixpkgs.nixlore.dev> <118405.patch.127b4d13deab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118405#discussion_r606797656
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +grafanaPlugin rec {
> +  pname = "doitintl-bigquery-datasource";
> +  version = "2.0.1";
> +  zipHash = "sha256-tZyvER/rxL+mo2tgxFvwSIAmjFm/AnZ0RgvmD1YAE2U=";
> +  meta = with lib; {
> +    description = "BigQuery DataSource for Grafana";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jwygoda ];

You'll need to add yourself to maintainers/maintainer-list.nix too :)
