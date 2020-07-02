From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Thu, 02 Jul 2020 06:17:16 +0000
Message-ID: <91634.rc448771396@nixpkgs.nixlore.dev>
In-Reply-To: <91634.patch.cb2ab83d3ea6@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.patch.cb2ab83d3ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r448771396
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5590,6 +5590,8 @@ in
>  
>    nwdiag = with python3Packages; toPythonApplication nwdiag;
>  
> +  nxpmicro-mfgtools = callPackage ../applications/science/electronics/nxpmicro-mfgtools { };

```suggestion
  nxpmicro-mfgtools = callPackage ../applications/science/electronics/nxpmicro-mfgtools { };
```

Many other derive flashing utilities (e.g. `esptool`, `stm32flash`) are in `development/tools/misc`, so that may be the more logical location.
