From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Mon, 10 May 2021 23:12:06 +0000
Message-ID: <122472.rc629740072@nixpkgs.nixlore.dev>
In-Reply-To: <122472.patch.f9595e4ffc28@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev> <122472.patch.f9595e4ffc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#discussion_r629740072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
> @@ -1,30 +1,29 @@
> [...]
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/tcllib/bwidget-${version}.tar.gz";
>      sha256 = "0wm6hk3rnqhnn2cyw24drqwbfnysp6jyfi8lc1vih5k704a955lf";
>    };
>  
>    dontBuild = true;
> +  propagatedBuildInputs = [tk];

```suggestion
  propagatedBuildInputs = [ tk ];
```
