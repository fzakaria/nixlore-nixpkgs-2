From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: init at 0.4.2
Date: Tue, 28 Mar 2023 21:27:25 +0000
Message-ID: <223168.rc1151168961@nixpkgs.nixlore.dev>
In-Reply-To: <223168.rc1151065572@nixpkgs.nixlore.dev>
References: <223168@nixpkgs.nixlore.dev> <223168.rc1151065572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223168#discussion_r1151168961
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-hKk5pcop8rb5Q+IVchcl+XhMc3DCBBPn5P+AkAb9XxI=";
> +  };
> +
> +  cargoSha256 = "sha256-edi6/Md6KebKM3wHArZe1htUCg0/BqMVZKA4xEH25GI=";
> +
> +  RUSTC_BOOTSTRAP = 1;

We can keep RUSTC_BOOTSTRAP for aarch64 and riscv64 then. :)
