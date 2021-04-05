From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: add bigquery-grafana plugin
Date: Mon, 05 Apr 2021 16:34:16 +0000
Message-ID: <118405.rc607188121@nixpkgs.nixlore.dev>
In-Reply-To: <118405.rc606797656@nixpkgs.nixlore.dev>
References: <118405@nixpkgs.nixlore.dev> <118405.rc606797656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118405#discussion_r607188121
X-GitHub-Login: jwygoda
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

done
