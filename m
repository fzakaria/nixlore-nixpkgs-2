From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix invalid cargoSha256
Date: Sun, 11 Apr 2021 16:18:08 +0000
Message-ID: <119148.c817332798@nixpkgs.nixlore.dev>
In-Reply-To: <119148@nixpkgs.nixlore.dev>
References: <119148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119148#issuecomment-817332798
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andresilva could you repro this? Or was the SHA copied from the Hydra error?

Cause I tried both:

- building polkadot on master (07102206f191b8c47c308cfd93c56353502c7d43)
- `nix build github:Nixos/nixpkgs/c1c617ff8dcb42c05e4e8a20ddc0dde1a50b3dd3#polkadot` (the commit hydra built)

And they both built fine, on `x86_64-linux`.
