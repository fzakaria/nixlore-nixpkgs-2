From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Mon, 07 Mar 2022 11:18:01 +0000
Message-ID: <162538.rc820609109@nixpkgs.nixlore.dev>
In-Reply-To: <162538.r901553976@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.r901553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r820609109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
> @@ -153,7 +153,9 @@ with python.pkgs; buildPythonApplication rec {
>        --subst-var-by SPDX_LICENSE_LIST_DATA '${spdx-license-list-data.json}'
>  
>      substituteInPlace setup.py \
> -      --replace "zeroconf==0.37.*" "zeroconf"
> +      --replace "wsproto==1.0.*" "wsproto" \
> +      --replace "zeroconf==0.38.*" "zeroconf"
> +

```suggestion
```
nit
