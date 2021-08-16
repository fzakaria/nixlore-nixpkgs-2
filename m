From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif.
Date: Mon, 16 Aug 2021 14:19:04 +0000
Message-ID: <134067.rc689579492@nixpkgs.nixlore.dev>
In-Reply-To: <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev> <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067#discussion_r689579492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +    description = "Grace is a WYSIWYG 2D plotting tool.";
> +    longDescription = "Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif. Grace is a descendant of ACE/gr, also known as Xmgr, and runs on practically any version of Unix-like OS.";
> +
> +    platforms = platforms.linux ++ platforms.darwin;
> +    license = licenses.gpl2Only;
> +
> +    maintainers = with maintainers; [ netforceexplorer ];

```suggestion
    homepage = "https://plasma-gate.weizmann.ac.il/Grace/";
    description = "Grace is a WYSIWYG 2D plotting tool.";
    longDescription = "Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif. Grace is a descendant of ACE/gr, also known as Xmgr, and runs on practically any version of Unix-like OS.";
    platforms = platforms.unix;
    license = licenses.gpl2Only;
    maintainers = with maintainers; [ netforceexplorer ];
```
