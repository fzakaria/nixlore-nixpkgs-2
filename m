From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Fri, 22 Sep 2023 16:24:36 +0000
Message-ID: <119856.rc1334594905@nixpkgs.nixlore.dev>
In-Reply-To: <119856.patch.cd67657ae2df@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.patch.cd67657ae2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r1334594905
X-GitHub-Login: PedroHLC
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

Does it work having all the three? I know it works for aarch64 because it's what I used/use, but I didn't see this before.
