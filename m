From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.prometheus-flask-exporter: init at 0.18.1
Date: Sun, 31 Jan 2021 16:49:52 +0000
Message-ID: <111474.rc567452880@nixpkgs.nixlore.dev>
In-Reply-To: <111474.patch.17959634d32c@nixpkgs.nixlore.dev>
References: <111474@nixpkgs.nixlore.dev> <111474.patch.17959634d32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111474#discussion_r567452880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4721,6 +4721,8 @@ in {
>  
>    prometheus_client = callPackage ../development/python-modules/prometheus_client { };
>  
> +  prometheus_flask_exporter = callPackage ../development/python-modules/prometheus_flask_exporter { };

```suggestion
  prometheus-flask-exporter = callPackage ../development/python-modules/prometheus-flask-exporter { };
```

We adhere to the PEP replaces _ with -.
