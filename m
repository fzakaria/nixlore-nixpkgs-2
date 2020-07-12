From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prometheus_flask_exporter: init at 0.15.4
Date: Sun, 12 Jul 2020 16:25:03 +0000
Message-ID: <89720.rc453336296@nixpkgs.nixlore.dev>
In-Reply-To: <89720.r446892349@nixpkgs.nixlore.dev>
References: <89720@nixpkgs.nixlore.dev> <89720.r446892349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89720#discussion_r453336296
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-flask-exporter/default.nix b/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "prometheus-flask-exporter";

`fetchPypi` can't seem to find `prometheus-flask-exporter`.
It works with `prometheus_flask_exporter` with underscores instead of dashes.
