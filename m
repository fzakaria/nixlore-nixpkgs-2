From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tillitis-{gateware,firmware,qemu}: init at 23.03.1
Date: Mon, 24 Apr 2023 12:43:54 +0000
Message-ID: <227404.rc1175229040@nixpkgs.nixlore.dev>
In-Reply-To: <227404.patch.ac84126b8cb0@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev> <227404.patch.ac84126b8cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404#discussion_r1175229040
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tillitis/firmware-usb2serial.nix b/pkgs/misc/tillitis/firmware-usb2serial.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  hardeningDisable = [ "all" ];
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [
> +    sdcc
> +  ];

not nativeBuildInputs?
