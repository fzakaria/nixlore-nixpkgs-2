From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.prometheus-flask-exporter: init at 0.18.1
Date: Sun, 31 Jan 2021 16:50:18 +0000
Message-ID: <111474.rc567452953@nixpkgs.nixlore.dev>
In-Reply-To: <111474.r579912958@nixpkgs.nixlore.dev>
References: <111474@nixpkgs.nixlore.dev> <111474.r579912958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111474#discussion_r567452953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus_flask_exporter/default.nix b/pkgs/development/python-modules/prometheus_flask_exporter/default.nix
> @@ -0,0 +1,20 @@
> +{ buildPythonPackage, fetchPypi, flask, lib, prometheus_client }:
> +
> +buildPythonPackage rec {
> +  pname = "prometheus_flask_exporter";

```suggestion
  pname = "prometheus-flask-exporter";
```
