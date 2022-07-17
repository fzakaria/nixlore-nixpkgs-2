From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.apache-airflow: 2.2.4 -> 2.3.3
Date: Sun, 17 Jul 2022 22:53:47 +0000
Message-ID: <181234.rc922905843@nixpkgs.nixlore.dev>
In-Reply-To: <181234.patch.9e87eabe5508@nixpkgs.nixlore.dev>
References: <181234@nixpkgs.nixlore.dev> <181234.patch.9e87eabe5508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181234#discussion_r922905843
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -14,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "markdown-it-py";
> -  version = "2.0.1";
> +  version = "2.1.0";
>    format = "pyproject";

```suggestion
  format = "flit";
```
