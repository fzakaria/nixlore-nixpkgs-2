From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dssp: 4.0.5 -> 4.2.2.1
Date: Thu, 13 Apr 2023 22:30:09 +0000
Message-ID: <221957.rc1166087555@nixpkgs.nixlore.dev>
In-Reply-To: <221957.patch.62943901ddf7@nixpkgs.nixlore.dev>
References: <221957@nixpkgs.nixlore.dev> <221957.patch.62943901ddf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221957#discussion_r1166087555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dssp/default.nix b/pkgs/applications/science/biology/dssp/default.nix
> @@ -1,19 +1,31 @@
> [...]
> -    sha256 = "1x35rdcm4fch66pjbmy73lv0gdb6g9y3v023a66512a6nzsqjsir";
> +    sha256 = "sha256-vmGvC5d8LTo+pcY9sxwj0d6JvH8Lyk+QSOZo5raBci4=";
>    };
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  buildInputs = [ boost libcifpp zlib ];
> +  buildInputs = [ libcifpp-508 libmcfp zlib ];

```suggestion
  buildInputs = [ libcifpp' libmcfp zlib ];
```
