From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload-ng: init at 0.5.0b3.dev72
Date: Thu, 08 Jun 2023 16:25:26 +0000
Message-ID: <233100.rc1223289997@nixpkgs.nixlore.dev>
In-Reply-To: <233100.rc1206702761@nixpkgs.nixlore.dev>
References: <233100@nixpkgs.nixlore.dev> <233100.rc1206702761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233100#discussion_r1223289997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pyload-ng/default.nix b/pkgs/applications/networking/pyload-ng/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  version = "0.5.0b3.dev69";
> +  pname = "pyload-ng";
> +  format = "pyproject";
> +
> +  disabled = python3.pkgs.pythonOlder "3.8";
> +
> +  src = python3.pkgs.fetchPypi {

probably pkgs.fetchPypi https://github.com/NixOS/nixpkgs/pull/234043

```suggestion
  src = fetchPypi {
```
