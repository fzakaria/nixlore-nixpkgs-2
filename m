From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Wed, 20 Jul 2022 01:56:06 +0000
Message-ID: <168826.c1189718282@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1189718282
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the following repository and youtube video which is largely based on the work from this PR. It describes how to flash our bootloader to the VisionFive board, and provides a script for doing it `nix run github:matthewcroughan/visionfive-nix#flashBootloader`, and how to build a bootable sd image for the board with the desired configuration.

https://youtu.be/cmjK8SLIx9E
https://github.com/MatthewCroughan/visionfive-nix
