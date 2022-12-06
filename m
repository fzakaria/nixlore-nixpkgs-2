From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ipp-usb: add package and module
Date: Tue, 06 Dec 2022 19:35:07 +0000
Message-ID: <202909.rc1041379161@nixpkgs.nixlore.dev>
In-Reply-To: <202909.patch.c3c187bfd680@nixpkgs.nixlore.dev>
References: <202909@nixpkgs.nixlore.dev> <202909.patch.c3c187bfd680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202909#discussion_r1041379161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ipp-usb/default.nix b/pkgs/os-specific/linux/ipp-usb/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "ipp-usb";
> +    rev = version;
> +    sha256 = "sha256-sbPQWKqkTaD3kLNs0noVIzAN9cwDEaULsqO7SMQH2Jo=";
> +  };
> +
> +  patchPhase = ''
> +    # rebuild with patched paths
> +    rm ipp-usb.8

Can't we use make -B instead?
