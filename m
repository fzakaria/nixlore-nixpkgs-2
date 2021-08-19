From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add librem-ec-acpi-dkms kernel module
Date: Thu, 19 Aug 2021 19:28:34 +0000
Message-ID: <134850.rc692421197@nixpkgs.nixlore.dev>
In-Reply-To: <134850.patch.b1bdd8ef64a0@nixpkgs.nixlore.dev>
References: <134850@nixpkgs.nixlore.dev> <134850.patch.b1bdd8ef64a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134850#discussion_r692421197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix
> @@ -0,0 +1,36 @@
> [...]
> +  patches = [
> +    ./librem-ec-acpi-dkms.patch
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://source.puri.sm/nicole.gaerber/librem-ec-acpi-dkms";
> +    license = lib.licenses.gpl2;
> +    description = "Kernel module for the Purism Librem EC ACPI DKMS";

Missing maintainer.
