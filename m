From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 06:45:55 +0000
Message-ID: <121648.rc625542431@nixpkgs.nixlore.dev>
In-Reply-To: <121648.patch.e6d1079b9b99@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.patch.e6d1079b9b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625542431
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
> @@ -1,39 +1,47 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "jupytext";
> -  version = "1.11.0";
> +  version = "1.11.2";
>  
>    disabled = isPy27;

See https://github.com/mwouts/jupytext/blob/master/setup.py#L41

```suggestion
  disabled = pythonOlder "3.6";
```
