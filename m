From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Thu, 08 Jul 2021 12:42:07 +0000
Message-ID: <124902.c876406366@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-876406366
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation. I uncommented the kernelPatches and added the line to configuration.nix, but that did not fix the original problem. I also tried adding encrypted_keys to boot.initrd.luks.cryptoModules, that also did not work. So I am back to the kernelPatches for now!
