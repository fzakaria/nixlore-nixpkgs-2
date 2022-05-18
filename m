From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] curtail: init at 1.3.0
Date: Wed, 18 May 2022 20:59:28 +0000
Message-ID: <173520.rc876373953@nixpkgs.nixlore.dev>
In-Reply-To: <173520.r977640361@nixpkgs.nixlore.dev>
References: <173520@nixpkgs.nixlore.dev> <173520.r977640361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173520#discussion_r876373953
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/curtail/default.nix b/pkgs/applications/graphics/curtail/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  # Tells the Python builder to use normal building methods instead of using a setup.py
> +  format = "other";
> +
> +  preInstall = ''
> +    patchShebangs --build /build/source/build-aux/meson/postinstall.py
> +  '';
> +  postInstall = ''

```suggestion
  '';

  postInstall = ''
```
