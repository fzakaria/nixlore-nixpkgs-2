From: "avieth" <avieth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librem-ec-acpi-dkms: init at 0.9.1
Date: Thu, 19 Aug 2021 20:02:51 +0000
Message-ID: <134856.rc692445820@nixpkgs.nixlore.dev>
In-Reply-To: <134856.rc692438334@nixpkgs.nixlore.dev>
References: <134856@nixpkgs.nixlore.dev> <134856.rc692438334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134856#discussion_r692445820
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  patches = [
> +    ./librem-ec-acpi-dkms.patch
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://source.puri.sm/nicole.gaerber/librem-ec-acpi-dkms";
> +    maintainer = "Nicole Faerber (nicole.faerber@puri.sm)";

Is this field meant to be the maintainer of the nix, or the maintainer of the software package itself? Both?
