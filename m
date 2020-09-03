From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup, lvm2, systemd: Break cyclic dependency at a different point
Date: Thu, 03 Sep 2020 16:07:19 +0000
Message-ID: <97008.c686595721@nixpkgs.nixlore.dev>
In-Reply-To: <97008@nixpkgs.nixlore.dev>
References: <97008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97008#issuecomment-686595721
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~`$ nix-build nixos/release-combined.nix -A nixos.tests.simple.x86_64-linux` builds successfully so I don't think it is needed after all.~

`$ nix-build nixos/release-combined.nix -A nixos.tests.installer.simple.x86_64-linux` builds, so I think I was wrong.
