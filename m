From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgda6: init at 6.0.0
Date: Mon, 01 Feb 2021 18:41:25 +0000
Message-ID: <111597.rc568054086@nixpkgs.nixlore.dev>
In-Reply-To: <111597.patch.4d77a1ef3948@nixpkgs.nixlore.dev>
References: <111597@nixpkgs.nixlore.dev> <111597.patch.4d77a1ef3948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111597#discussion_r568054086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgda/6.x.nix b/pkgs/development/libraries/libgda/6.x.nix
> @@ -0,0 +1,87 @@
> [...]
> +      attrPath = "libgda6";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "Database access library";
> +    homepage = "https://www.gnome-db.org/";
> +    license = [ licenses.lgpl2 licenses.gpl2 ];

```suggestion
    license = with licenses; [ lgpl2 gpl2 ];
```

[l]gpl2Only or [l]gpl2Plus?
