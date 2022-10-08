From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Sat, 08 Oct 2022 11:17:55 +0000
Message-ID: <194954.rc990628914@nixpkgs.nixlore.dev>
In-Reply-To: <194954.patch.efcbc9daf5d5@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev> <194954.patch.efcbc9daf5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954#discussion_r990628914
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bip_utils/default.nix b/pkgs/development/python-modules/bip_utils/default.nix
> @@ -4,22 +4,39 @@
> [...]
> +    pysha3
> +    cbor2
> +    pynacl
> +    coincurve
> +    crcmod
> +    ed25519-blake2b
> +    py-sr25519-bindings
> +    pycryptodome

How were we getting away without half of these before? The package's requirements don't appear to have changed a lot since 2.5.1.
