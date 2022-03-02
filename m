From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-pve-exporter: init at 2.2.2
Date: Wed, 02 Mar 2022 14:05:34 +0000
Message-ID: <159986.rc817721796@nixpkgs.nixlore.dev>
In-Reply-To: <159986.r897618872@nixpkgs.nixlore.dev>
References: <159986@nixpkgs.nixlore.dev> <159986.r897618872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159986#discussion_r817721796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-pve-exporter/default.nix b/pkgs/development/python-modules/prometheus-pve-exporter/default.nix
> @@ -0,0 +1,34 @@
> +{ lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  prometheus-client,
> +  proxmoxer,
> +  pyyaml,
> +  requests,
> +  werkzeug

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
, prometheus-client
, proxmoxer
, pyyaml
, requests
, werkzeug
```
