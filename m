From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librem-ec-acpi-dkms: init at 0.9.1
Date: Fri, 20 Aug 2021 21:28:15 +0000
Message-ID: <134856.rc693227726@nixpkgs.nixlore.dev>
In-Reply-To: <134856.patch.1b3159e9887d@nixpkgs.nixlore.dev>
References: <134856@nixpkgs.nixlore.dev> <134856.patch.1b3159e9887d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134856#discussion_r693227726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21334,6 +21334,8 @@ with pkgs;
>  
>      it87 = callPackage ../os-specific/linux/it87 {};
>  
> +    librem-ec-acpi-dkms = callPackage ../os-specific/linux/purism/librem-ec-acpi-dkms.nix {};

```suggestion
    librem-ec-acpi-dkms = callPackage ../os-specific/linux/purism/librem-ec-acpi-dkms {};
```
