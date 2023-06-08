From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixosTests: fix tests that relies on an empty rootfs using a bootloader
Date: Thu, 08 Jun 2023 15:22:10 +0000
Message-ID: <234030.c1582808620@nixpkgs.nixlore.dev>
In-Reply-To: <234030@nixpkgs.nixlore.dev>
References: <234030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234030#issuecomment-1582808620
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm quite certain that at least `nixosTests.lvm2.lvm-raid-sd-stage-1-linux-latest` needs the `mountHostNixStore` fix. Just tested it again on `nixos-unstable`.

which is here: https://github.com/NixOS/nixpkgs/pull/234030/commits/ff3936e14b727d3a29d1a3212d6919055ac61804 right ?
