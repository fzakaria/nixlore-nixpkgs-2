From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.8.29 -> 0.8.30
Date: Sat, 10 Apr 2021 16:54:16 +0000
Message-ID: <118901.c817170274@nixpkgs.nixlore.dev>
In-Reply-To: <118901@nixpkgs.nixlore.dev>
References: <118901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118901#issuecomment-817170274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Looks like](https://hydra.nixos.org/job/nixpkgs/trunk/polkadot.x86_64-linux) this bump broke it:
```
hash mismatch in fixed-output derivation '/nix/store/qc3dla2iwhh2bdnsbdq6l96n6kd03zh6-polkadot-0.8.30-vendor.tar.gz':
  wanted: sha256:1xcadx5vnnaygqksyh58qc2jjgpg7hfgi3149l64aaf72316vi84
  got:    sha256:18hfv4vn48g9b9hkdvqihy76mm212m7qz9yin4i4j270m9qrnsm5
```
