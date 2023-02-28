From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `--target-host` to `nixos-generate-config` and `nixos-install`
Date: Tue, 28 Feb 2023 19:19:34 +0000
Message-ID: <217891.c1448730385@nixpkgs.nixlore.dev>
In-Reply-To: <217891@nixpkgs.nixlore.dev>
References: <217891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217891#issuecomment-1448730385
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, I have done this manually:

1. `nixos-rebuild build --flake <flake>`
2. `nix-copy-closure --to <host> result`
3. (on remote) `nixos-install --system <system-closure>`

Of course, that requires `nixos-install` on the target!
