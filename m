From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Sun, 09 Feb 2025 14:42:16 +0000
Message-ID: <253751.c2646334185@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-2646334185
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try this on arch linux, so that might be an issue. Could you share the exact command you used, just so we're sure there's no misunderstanding about that?

These work for me:

`nix build github:nixos/nixpkgs/nixos-24.11#python312Packages.meson`
`nix build github:nixos/nixpkgs/master#python312Packages.meson`
`nix build github:nixos/nixpkgs/nixos-24.05#python312Packages.meson`
