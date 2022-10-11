From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Tue, 11 Oct 2022 10:43:02 +0000
Message-ID: <194954.rc992155333@nixpkgs.nixlore.dev>
In-Reply-To: <194954.rc990628914@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev> <194954.rc990628914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954#discussion_r992155333
X-GitHub-Login: StarGate01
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

I am not sure myself, but found the packages to be required at runtime when actually trying to use the library. I suspect they might have slipped though earlier.
