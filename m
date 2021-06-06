From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veikk-linux-driver-gui: init at 2.0
Date: Sun, 06 Jun 2021 00:01:09 +0000
Message-ID: <125859.rc646050875@nixpkgs.nixlore.dev>
In-Reply-To: <125859.patch.19f80f0d3270@nixpkgs.nixlore.dev>
References: <125859@nixpkgs.nixlore.dev> <125859.patch.19f80f0d3270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125859#discussion_r646050875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -870,6 +870,11 @@ in
>  
>    tnat64 = callPackage ../tools/networking/tnat64 { };
>  
> +  veikk-linux-driver-gui = callPackage ../tools/misc/veikk-linux-driver-gui {
> +    inherit (qt5) qmake;
> +    inherit (qt5) mkDerivation;
> +  };

```suggestion
  veikk-linux-driver-gui = libsForQt5.callPackage ../tools/misc/veikk-linux-driver-gui { };
```
