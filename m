From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Fri, 22 Sep 2023 16:31:21 +0000
Message-ID: <119856.rc1334601655@nixpkgs.nixlore.dev>
In-Reply-To: <119856.rc1334594905@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.rc1334594905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r1334601655
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-common.nix b/nixos/modules/virtualisation/oci-common.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # VNC console
> +    "console=tty1"
> +
> +    # x86_64-linux
> +    "console=ttyS0"
> +
> +    # aarch64-linux
> +    "console=ttyAMA0,115200"

Yes: https://www.kernel.org/doc/html/latest/admin-guide/serial-console.html

> It is possible to specify multiple devices for console output. You can define a new kernel command line option to select which device(s) to use for console output.
