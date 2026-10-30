From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ourpaint: init at 0.1
Date: Fri, 30 Oct 2026 14:47:53 +0000
Message-ID: <209448.rc4424884264@nixpkgs.nixlore.dev>
In-Reply-To: <209448.patch.430495ec32c5@nixpkgs.nixlore.dev>
References: <209448@nixpkgs.nixlore.dev> <209448.patch.430495ec32c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209448#discussion_r4424884264
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lagui/package.nix b/pkgs/by-name/la/lagui/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  propagatedBuildInputs = [
> +    freetype
> +    glew
> +    libGL
> +    libpng
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXi

```suggestion
    libx11
    libxcursor
    libxi
```
