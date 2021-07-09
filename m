From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Fri, 09 Jul 2021 12:39:52 +0000
Message-ID: <129753.rc666918121@nixpkgs.nixlore.dev>
In-Reply-To: <129753.patch.613ac8e2bd26@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.patch.613ac8e2bd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r666918121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/sachet.nix b/pkgs/servers/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,26 @@
> [...]
> +    meta = with lib; {
> +      description = "Sachet is an SMS alerting tool for the Prometheus Alertmanager.";
> +      homepage = "https://github.com/messagebird/sachet";
> +      license = licenses.bsd2;
> +      maintainers = with maintainers; [ govanify ];
> +    };
> +  };
> +}

```suggestion
  };
```
