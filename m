From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Wed, 28 Dec 2022 17:50:11 +0000
Message-ID: <207534.rc1058507373@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.7664296eed31@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.7664296eed31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1058507373
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eglexternalplatform/default.nix b/pkgs/development/libraries/eglexternalplatform/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --replace "/usr/include/EGL" "$out/include"
> +    mkdir -p "$out/share/pkgconfig"
> +    cp eglexternalplatform.pc "$out/share/pkgconfig/"
> +  '';
> +
> +  meta = with lib; {
> +    description = "The EGLStream-based Wayland external platform";
> +    homepage = "https://github.com/NVIDIA/egl-wayland/";

Wrong project.

```suggestion
    description = "The EGL External Platform interface";
    homepage = "https://github.com/NVIDIA/eglexternalplatform";
```
