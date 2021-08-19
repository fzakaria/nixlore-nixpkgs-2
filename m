From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librem-ec-acpi-dkms: init at 0.9.1
Date: Thu, 19 Aug 2021 19:51:06 +0000
Message-ID: <134856.rc692438334@nixpkgs.nixlore.dev>
In-Reply-To: <134856.patch.1b3159e9887d@nixpkgs.nixlore.dev>
References: <134856@nixpkgs.nixlore.dev> <134856.patch.1b3159e9887d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134856#discussion_r692438334
X-GitHub-Login: SuperSandro2000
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

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
