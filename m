From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.prometheus-flask-exporter: init at 0.18.1
Date: Sun, 31 Jan 2021 23:20:28 +0000
Message-ID: <111474.rc567501189@nixpkgs.nixlore.dev>
In-Reply-To: <111474.rc567468160@nixpkgs.nixlore.dev>
References: <111474@nixpkgs.nixlore.dev> <111474.rc567468160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111474#discussion_r567501189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-flask-exporter/default.nix b/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
> @@ -0,0 +1,21 @@
> +{ buildPythonPackage, fetchPypi, flask, lib, prometheus_client }:
> +
> +buildPythonPackage rec {
> +  pname = "prometheus-flask-exporter";
> +  version = "0.18.1";
> +
> +  src = fetchPypi {
> +    pname = "prometheus_flask_exporter";

Thats totally fine.
