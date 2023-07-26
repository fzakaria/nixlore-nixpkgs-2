From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Wed, 26 Jul 2023 09:51:40 +0000
Message-ID: <243777.rc1274694292@nixpkgs.nixlore.dev>
In-Reply-To: <243777.patch.bc65031eba8f@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev> <243777.patch.bc65031eba8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#discussion_r1274694292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
> @@ -111,6 +111,11 @@ in stdenv.mkDerivation {
>    # making the build fail, as that path does not exist
>    dontFixCmake = true;
>  
> +  postPatch =  ''
> +    substituteInPlace     externals/Vulkan-Headers/CMakeLists.txt \

```suggestion
    substituteInPlace externals/Vulkan-Headers/CMakeLists.txt \
```
