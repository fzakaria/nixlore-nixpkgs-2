From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: 1.0.24 -> 1.0.25
Date: Tue, 22 Feb 2022 07:30:50 +0000
Message-ID: <159027.c1047501550@nixpkgs.nixlore.dev>
In-Reply-To: <159027@nixpkgs.nixlore.dev>
References: <159027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159027#issuecomment-1047501550
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg says that it fails on aarch64-darwin, whereas before update [it seems](https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libusb1.aarch64-darwin) OK.

EDIT: with x86_64-darwin it's unclear; I find it possible that the change suffers from the same regression there as well.
