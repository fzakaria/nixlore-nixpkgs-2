From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unbreak paperspace
Date: Mon, 02 Nov 2020 13:02:42 +0000
Message-ID: <102424.rc515955820@nixpkgs.nixlore.dev>
In-Reply-To: <102424.patch.a1735ae5237a@nixpkgs.nixlore.dev>
References: <102424@nixpkgs.nixlore.dev> <102424.patch.a1735ae5237a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102424#discussion_r515955820
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradient_statsd/default.nix b/pkgs/development/python-modules/gradient_statsd/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchPypi, buildPythonPackage
> +, boto3, requests, datadog, configparser, python
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gradient_statsd";
> +  version = "1.0.1";
> +

```suggestion

  disabled = !isPy3k;

```
