From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Mon, 24 Aug 2020 11:53:42 +0000
Message-ID: <95863.rc475545244@nixpkgs.nixlore.dev>
In-Reply-To: <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r475545244
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pylode/default.nix b/pkgs/misc/pylode/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, buildPythonApplication, fetchFromGitHub, rdflib, rdflib-jsonld, requests, dateutil, markdown, jinja2, isodate, gunicorn, falcon, pytest, six }:
> +

Break onto separate lines and sort the packages alphabetically like:

```suggestion
{ lib
, buildPythonApplication
, fetchFromGitHub
, dateutil
, falcon
, ...
}:
```
