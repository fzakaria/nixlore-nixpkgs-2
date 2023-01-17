From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Tue, 17 Jan 2023 10:14:54 +0000
Message-ID: <210812.c1385152889@nixpkgs.nixlore.dev>
In-Reply-To: <210812@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#issuecomment-1385152889
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (commit 9fc47e6db3f) broke our `amazonImage` build and thus is blocking both unstable NixOS channels.  https://hydra.nixos.org/build/205943384

EDIT: local testing e.g. by
```bash
nix build -f nixos/release-combined.nix nixos.amazonImage.x86_64-linux
```
