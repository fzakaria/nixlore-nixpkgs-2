From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add flatmesh library via '-D BUILD_FLAT_MESH:BOOL=ON'
Date: Thu, 18 Mar 2021 22:32:55 +0000
Message-ID: <116786.rc597286445@nixpkgs.nixlore.dev>
In-Reply-To: <116786.patch.93ec1d1b71a9@nixpkgs.nixlore.dev>
References: <116786@nixpkgs.nixlore.dev> <116786.patch.93ec1d1b71a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116786#discussion_r597286445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -101,6 +101,7 @@ mkDerivation rec {
>    ];
>  
>    cmakeFlags = [
> +    "-D BUILD_FLAT_MESH:BOOL=ON"

```suggestion
    "-DBUILD_FLAT_MESH:BOOL=ON"
```
this should eliminate any potential quoting issues.
