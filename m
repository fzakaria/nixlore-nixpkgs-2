From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jinja2-cli: init at 0.8.2
Date: Sat, 25 Jun 2022 15:20:26 +0000
Message-ID: <178911.rc906694970@nixpkgs.nixlore.dev>
In-Reply-To: <178911.patch.7be0052e2883@nixpkgs.nixlore.dev>
References: <178911@nixpkgs.nixlore.dev> <178911.patch.7be0052e2883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178911#discussion_r906694970
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jinja2-cli/default.nix b/pkgs/development/tools/jinja2-cli/default.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub, lib, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "jinja2-cli";
> +  version = "0.8.2";
> +  format = "setuptools";
> +
> +  src = python3Packages.fetchPypi {

```suggestion
  src = python3.pkgs.fetchPypi {
```
