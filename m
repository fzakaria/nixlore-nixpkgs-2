From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/3dslicer binary
Date: Sun, 16 Aug 2020 02:28:34 +0000
Message-ID: <95514.rc471055628@nixpkgs.nixlore.dev>
In-Reply-To: <95514.patch.283235014fa6@nixpkgs.nixlore.dev>
References: <95514@nixpkgs.nixlore.dev> <95514.patch.283235014fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95514#discussion_r471055628
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/3dslicer-binary/default.nix b/pkgs/applications/misc/3dslicer-binary/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ] 
> +    ++ ( with pkgs.qt5; [qtbase qtsvg qtwebengine qtscript qtxmlpatterns])
> +  );
> +
> +
> +  buildInputs = 
> +    [
> +      pkgs.gcc-unwrapped

available at build time anyway
```suggestion
```
