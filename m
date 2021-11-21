From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: default memorySize 384 -> 1024
Date: Sun, 21 Nov 2021 11:25:27 +0000
Message-ID: <146804.c974798157@nixpkgs.nixlore.dev>
In-Reply-To: <146804@nixpkgs.nixlore.dev>
References: <146804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146804#issuecomment-974798157
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Opinions on setting it to `2047`? 2047 instead of 2048 because i saw this comment `nixos/tests/nexus.nix: { virtualisation.memorySize = 2047; # qemu-system-i386 has a 2047M limit` https://bugs.launchpad.net/maas-test/+bug/1257891

Sounds good to me, considering it shouldn't consume more memory for tests that don't use it.
