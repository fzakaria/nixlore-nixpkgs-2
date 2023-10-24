From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 24 Oct 2023 09:35:44 +0000
Message-ID: <231951.rc1369882847@nixpkgs.nixlore.dev>
In-Reply-To: <231951.patch.042fbb0509ba@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.patch.042fbb0509ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1369882847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7683,6 +7683,8 @@ with pkgs;
>  
>    edk2-uefi-shell = callPackage ../tools/misc/edk2-uefi-shell { };
>  
> +  lanzaboote-uefi-stub = callPackage ../os-specific/uefi/lanzaboote { };

The attr is lanzaboote-uefi-stub, the directory just lanzaboote and the pname lanzaboote-stub. Can we reduce that to just two?

```suggestion
  lanzaboote-uefi-stub = callPackage ../os-specific/uefi/lanzaboote-stub { };
```
