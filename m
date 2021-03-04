From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 00:51:33 +0000
Message-ID: <115016.rc586926333@nixpkgs.nixlore.dev>
In-Reply-To: <115016.patch.842e35e2814c@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev> <115016.patch.842e35e2814c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#discussion_r586926333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adext/default.nix b/pkgs/development/python-modules/adext/default.nix
> @@ -1,24 +1,26 @@
> [...]
>    };
>  
> -  postPatch = ''
> -    substituteInPlace setup.py \
> -      --replace "alarmdecoder==1.13.2" "alarmdecoder>=1.13.2"
> -  '';
> +  nativeBuildInputs = [
> +    setuptools_scm

```suggestion
    setuptools-scm
```
