From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "release.nix: add aarch64-darwin as a supportedSystem"
Date: Mon, 31 May 2021 12:33:03 +0000
Message-ID: <125076.c851459834@nixpkgs.nixlore.dev>
In-Reply-To: <125076@nixpkgs.nixlore.dev>
References: <125076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125076#issuecomment-851459834
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice summary, thanks.

So, the same will go for 21.05 for now?  I.e. removing from [nixpkgs-21.05-darwin](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-21.05-darwin).  And then adding separate single-platform jobsets for master and 21.05?  (possibly with channels)

_I mean, the nixpkgs-unstable channel seems to have been primarily useful for (x86_64-)darwin, as you get benefits from NixOS tests even when not using NixOS itself._
