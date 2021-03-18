From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xedit: init at 1.2.2
Date: Thu, 18 Mar 2021 20:38:05 +0000
Message-ID: <116778.rc597225597@nixpkgs.nixlore.dev>
In-Reply-To: <116778.patch.c236b3c14ef5@nixpkgs.nixlore.dev>
References: <116778@nixpkgs.nixlore.dev> <116778.patch.c236b3c14ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116778#discussion_r597225597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xedit/default.nix b/pkgs/applications/editors/xedit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    libX11
> +    libXaw
> +    libXmu
> +    libXt
> +  ];
> +
> +  configureFlags = [ "--with-lispdir=$out/share/X11/xedit/lisp"
> +                     "--with-appdefaultdir=$out/share/X11/app-defaults"];

```suggestion
  configureFlags = [
    "--with-lispdir=$out/share/X11/xedit/lisp"
    "--with-appdefaultdir=$out/share/X11/app-defaults"
  ];
```
