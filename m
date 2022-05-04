From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Samuela/jupyter stuff
Date: Wed, 04 May 2022 20:01:05 +0000
Message-ID: <171563.rc865291030@nixpkgs.nixlore.dev>
In-Reply-To: <171563.patch.32a801e1e631@nixpkgs.nixlore.dev>
References: <171563@nixpkgs.nixlore.dev> <171563.patch.32a801e1e631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171563#discussion_r865291030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipywidgets/default.nix b/pkgs/development/python-modules/ipywidgets/default.nix
> @@ -1,48 +1,40 @@
> [...]
> -    ${python.interpreter} -m unittest discover
> -  '';
> +  checkInputs = [ pytestCheckHook ];
>  
> -  meta = {
> +  meta = with lib; {
>      description = "IPython HTML widgets for Jupyter";
>      homepage = "http://ipython.org/";

```suggestion
    homepage = "https://ipython.org/";
```
