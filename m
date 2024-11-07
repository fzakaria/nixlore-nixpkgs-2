From: "Hyperfae" <Hyperfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Balena Etcher is broken
Date: Thu, 07 Nov 2024 01:32:11 +0000
Message-ID: <153537.c2461136259@nixpkgs.nixlore.dev>
In-Reply-To: <153537@nixpkgs.nixlore.dev>
References: <153537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153537#issuecomment-2461136259
X-GitHub-Login: Hyperfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Etcher has since been removed from nixpkgs due to the electron issue. If you still need to use it, you can run from an old version of nixpkgs:
```sh
NIXPKGS_ALLOW_INSECURE=1 nix run github:nixos/nixpkgs/nixos-20.09#etcher --impure
```
