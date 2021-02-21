From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: 1.0.30 -> 1.0.32
Date: Sun, 21 Feb 2021 06:29:59 +0000
Message-ID: <113707.rc579758951@nixpkgs.nixlore.dev>
In-Reply-To: <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
References: <113707@nixpkgs.nixlore.dev> <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113707#discussion_r579758951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -1,10 +1,102 @@
> [...]
> +      any raster image scanner hardware: flatbed scanners, hand-held scanners,
> +      video- and still-cameras, frame-grabbers, etc. For a list of supported
> +      scanners, see http://www.sane-project.org/sane-backends.html.
> +    '';
> +    homepage = "http://www.sane-project.org/";
> +    license = licenses.gpl2Plus;
> +
> +    maintainers = with maintainers; [ peti ];

```suggestion
    license = licenses.gpl2Plus;
    maintainers = with maintainers; [ peti ];
```
