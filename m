From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafanaPlugins: add grafadruid-druid-datasource plugin
Date: Fri, 30 Jul 2021 12:46:24 +0000
Message-ID: <132065.rc679897363@nixpkgs.nixlore.dev>
In-Reply-To: <132065.patch.db90da34820f@nixpkgs.nixlore.dev>
References: <132065@nixpkgs.nixlore.dev> <132065.patch.db90da34820f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132065#discussion_r679897363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +  version = "1.2.0";
> +  zipHash = "sha256-DPeyV2jZquSQcSE+HzvxArWEefs9bFNPjZwDFp+dIjg=";
> +  meta = with lib; {
> +      description = "Connects Grafana to Druid";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ nukaduka ];
> +      platforms = platforms.unix;
> +  };

```suggestion

  meta = with lib; {
    description = "Connects Grafana to Druid";
    license = licenses.asl20;
    maintainers = with maintainers; [ nukaduka ];
    platforms = platforms.unix;
  };
```
