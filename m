From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: init at 0.4.2
Date: Tue, 28 Mar 2023 18:44:28 +0000
Message-ID: <223168.rc1151026551@nixpkgs.nixlore.dev>
In-Reply-To: <223168.rc1150777817@nixpkgs.nixlore.dev>
References: <223168@nixpkgs.nixlore.dev> <223168.rc1150777817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223168#discussion_r1151026551
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      );
> +    };
> +  };
> +
> +  rustPlatform = cross.makeRustPlatform {
> +    inherit (cross.rustPlatform.rust) rustc cargo;
> +  };
> +

Indeed! That didn't even cause a rebuild.
