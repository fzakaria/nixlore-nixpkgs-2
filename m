From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: init at 1.5.2010
Date: Fri, 20 Nov 2020 12:54:14 +0000
Message-ID: <104377.rc527672084@nixpkgs.nixlore.dev>
In-Reply-To: <104377.patch.cb43266d22d6@nixpkgs.nixlore.dev>
References: <104377@nixpkgs.nixlore.dev> <104377.patch.cb43266d22d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104377#discussion_r527672084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/directx-shader-compiler/default.nix b/pkgs/tools/graphics/directx-shader-compiler/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A compiler to compile HLSL programs into DXIL and SPIR-V";
> +    homepage = "https://github.com/microsoft/DirectXShaderCompiler";
> +    platforms = platforms.all;
> +    license = licenses.ncsa;
> +    maintainers = [ maintainers.expipiplus1 ];

```suggestion
    maintainers = with maintainers; [ expipiplus1 ];
```
