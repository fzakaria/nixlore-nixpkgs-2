From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickable: init at 7.4.0
Date: Wed, 17 Aug 2022 11:25:50 +0000
Message-ID: <178760.rc947811111@nixpkgs.nixlore.dev>
In-Reply-To: <178760.patch.fa6b0f456e7e@nixpkgs.nixlore.dev>
References: <178760@nixpkgs.nixlore.dev> <178760.patch.fa6b0f456e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178760#discussion_r947811111
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clickable/default.nix b/pkgs/development/tools/clickable/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, fetchFromGitLab
> +, buildPythonPackage
> +, cookiecutter
> +, requests
> +, pyyaml
> +, jsonschema
> +, argcomplete

```suggestion
, argcomplete
, pytestCheckHook
```
