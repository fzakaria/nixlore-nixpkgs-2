From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: init at 1.5.2010
Date: Sun, 13 Dec 2020 12:24:52 +0000
Message-ID: <104377.rc541915000@nixpkgs.nixlore.dev>
In-Reply-To: <104377.rc541871179@nixpkgs.nixlore.dev>
References: <104377@nixpkgs.nixlore.dev> <104377.rc541871179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104377#discussion_r541915000
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/directx-shader-compiler/default.nix b/pkgs/tools/graphics/directx-shader-compiler/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # https://github.com/microsoft/DirectXShaderCompiler/blob/master/appveyor.yml#L63-L66
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mv bin/dxc* "$out/bin/"
> +    mkdir -p "$out/lib"
> +    mv lib/libdxcompiler.so* "$out/lib/"
> +    mkdir -p "$dev/include"
> +    cp -r "$src/include/dxc" "$dev/include/"

done
