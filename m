From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.11.1
Date: Sun, 05 Dec 2021 00:07:33 +0000
Message-ID: <148646.rc762492643@nixpkgs.nixlore.dev>
In-Reply-To: <148646.patch.baec7570ba9d@nixpkgs.nixlore.dev>
References: <148646@nixpkgs.nixlore.dev> <148646.patch.baec7570ba9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148646#discussion_r762492643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/imhex/default.nix b/pkgs/tools/security/imhex/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    gtk3
> +    pkgconfig
> +    capstone
> +    libGLU
> +    glfw3
> +    file
> +    curl.dev
> +    xlibs.libXdmcp.dev

```suggestion
    curl
    xlibs.libXdmcp
```

Is that not choosen automatically?
