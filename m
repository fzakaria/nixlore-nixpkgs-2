From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firmware and kernel patch for Realtek RTL8761b
Date: Sun, 20 Dec 2020 22:44:07 +0000
Message-ID: <107263.rc546447028@nixpkgs.nixlore.dev>
In-Reply-To: <107263.patch.81f4bca15c76@nixpkgs.nixlore.dev>
References: <107263@nixpkgs.nixlore.dev> <107263.patch.81f4bca15c76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107263#discussion_r546447028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/rtl8761b-firmware/default.nix b/pkgs/os-specific/linux/firmware/rtl8761b-firmware/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Realtek-OpenSource";
> +    repo = "android_hardware_realtek";
> +    rev = "rtk1395";
> +    sha256 = "sha256-vd9sZP7PGY+cmnqVty3sZibg01w8+UNinv8X85B+dzc=";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];

Please do not overwrite the phases.
