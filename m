From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovftool: 4.4.1-16812187 -> 4.5.0-20459872
Date: Sun, 05 Feb 2023 02:52:58 +0000
Message-ID: <214663.c1416907926@nixpkgs.nixlore.dev>
In-Reply-To: <214663@nixpkgs.nixlore.dev>
References: <214663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214663#issuecomment-1416907926
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:

- `NIXPKGS_ALLOW_UNFREE=1 nix build '.#ovftool' --impure`
- `./result/bin/ovftool https://channels.nixos.org/nixos-unstable/latest-nixos-x86_64-linux.ova nixos.ovf`
