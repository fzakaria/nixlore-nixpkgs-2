From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Wed, 01 Dec 2021 20:41:44 +0000
Message-ID: <124902.c984037389@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-984037389
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which one of those are required to be added?

sha256 and aes are already specified 

CONFIG_CRYPTO_HMAC is set to y so its already builtin

rng is a builtin too

so only the encrypted_keys should need to be added so could someone try just adding that?
