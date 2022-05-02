From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantum-driver: init at 1.1.84
Date: Mon, 02 May 2022 14:05:10 +0000
Message-ID: <158132.rc862875024@nixpkgs.nixlore.dev>
In-Reply-To: <158132.patch.129a6899a000@nixpkgs.nixlore.dev>
References: <158132@nixpkgs.nixlore.dev> <158132.patch.129a6899a000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158132#discussion_r862875024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9428,6 +9428,8 @@ with pkgs;
>  
>    poretools = callPackage ../applications/science/biology/poretools { };
>  
> +  pantum-driver = callPackage ../misc/drivers/pantum-driver { };

```suggestion
  pantum-driver = callPackage ../misc/drivers/pantum-driver {
    libjpeg8 = libjpeg.override { enableJpeg8 = true; };
  };
```
