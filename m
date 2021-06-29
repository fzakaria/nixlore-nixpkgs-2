From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 29 Jun 2021 21:39:11 +0000
Message-ID: <126894.rc660981797@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r660981797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gprof2dot/default.nix b/pkgs/development/python-modules/gprof2dot/default.nix
> @@ -1,12 +1,13 @@
>  { lib, fetchFromGitHub, buildPythonApplication, python, graphviz }:
>  
> -buildPythonApplication {
> -  name = "gprof2dot-2019-11-30";
> +buildPythonApplication rec {
> +  pname = "gprof2dot";
> +  version = "2019-11-30";

```suggestion
  version = "2019.11.30";
```
