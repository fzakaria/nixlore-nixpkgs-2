From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Sat, 17 Sep 2022 05:30:25 +0000
Message-ID: <189676.c1250004492@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1250004492
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we remove these assertions now? Seems there are no more concerns?

https://github.com/NixOS/nixpkgs/blob/74d81b49086d812d6beb2bfaa245ba0d454dbc3f/nixos/modules/system/boot/luksroot.nix#L908-L911
