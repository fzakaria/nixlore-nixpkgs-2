From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: 17.4.3 -> 18.1.4
Date: Sun, 02 Jul 2023 00:40:49 +0000
Message-ID: <240549.rc1249042984@nixpkgs.nixlore.dev>
In-Reply-To: <240549.patch.e0d25a052885@nixpkgs.nixlore.dev>
References: <240549@nixpkgs.nixlore.dev> <240549.patch.e0d25a052885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240549#discussion_r1249042984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -17,30 +18,36 @@
> [...]
> +        libGLU
> +        xorg.libXxf86vm
> +      ];
>  
>        src = runCommandLocal "${pname}-src.zip"
>          rec {
>            outputHashMode = "recursive";
>            outputHashAlgo = "sha256";

```suggestion
```
