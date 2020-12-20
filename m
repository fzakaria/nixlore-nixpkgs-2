From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firmware and kernel patch for Realtek RTL8761b
Date: Sun, 20 Dec 2020 16:44:27 +0000
Message-ID: <107263.rc546400758@nixpkgs.nixlore.dev>
In-Reply-To: <107263.rc546400246@nixpkgs.nixlore.dev>
References: <107263@nixpkgs.nixlore.dev> <107263.rc546400246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107263#discussion_r546400758
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/rtl8761b-firmware/default.nix b/pkgs/os-specific/linux/firmware/rtl8761b-firmware/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "rtk1395";
> +    sha256 = "sha256-vd9sZP7PGY+cmnqVty3sZibg01w8+UNinv8X85B+dzc=";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  installPhase = ''
> +    ls -la

Good catch, left over from debugging.
