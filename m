From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: debug output is unreproducible
Date: Tue, 15 Nov 2022 15:48:05 +0000
Message-ID: <201143.c1315503624@nixpkgs.nixlore.dev>
In-Reply-To: <201143@nixpkgs.nixlore.dev>
References: <201143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201143#issuecomment-1315503624
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this: `nixos/modules/system/boot/loader/grub/grub.nix` does not seem to include a `debug` output. Also, creating an ISO image using `nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=...` does not pull in any `grub-2.06-debug`-like paths in the Nix store.
