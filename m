From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-schema-for-humans: init at 0.27.0
Date: Sat, 02 Jan 2021 08:58:23 +0000
Message-ID: <108071.rc550860865@nixpkgs.nixlore.dev>
In-Reply-To: <108071.patch.50ca640f4498@nixpkgs.nixlore.dev>
References: <108071@nixpkgs.nixlore.dev> <108071.patch.50ca640f4498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108071#discussion_r550860865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-schema-for-humans/default.nix b/pkgs/development/python-modules/json-schema-for-humans/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, fetchurl
> +, pbr, click, dataclasses-json, htmlmin, jinja2, markdown2, pygments, pytz, pyyaml, requests, pytest, beautifulsoup4, tox

```suggestion
, pbr, click, dataclasses-json, htmlmin, jinja2, markdown2, pygments, pytz, pyyaml, requests, pytestCheckHook, beautifulsoup4, tox
```
