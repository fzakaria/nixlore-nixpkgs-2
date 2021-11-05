From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathlibtools: fix build
Date: Fri, 05 Nov 2021 09:30:27 +0000
Message-ID: <144633.rc743505299@nixpkgs.nixlore.dev>
In-Reply-To: <144633.patch.8fff75df4987@nixpkgs.nixlore.dev>
References: <144633@nixpkgs.nixlore.dev> <144633.patch.8fff75df4987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144633#discussion_r743505299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathlibtools/default.nix b/pkgs/development/python-modules/mathlibtools/default.nix
> @@ -1,5 +1,5 @@
>  { lib, buildPythonPackage, fetchPypi, PyGithub, GitPython, toml, click, tqdm,
> -  paramiko, networkx, pydot, pyyaml }:
> +  networkx, pydot, pyyaml, atomicwrites }:

```suggestion
, networkx, pydot, pyyaml, atomicwrites }:
```
