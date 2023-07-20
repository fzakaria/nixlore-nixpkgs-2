From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] edk2: 202211 -> 202305
Date: Thu, 20 Jul 2023 07:07:30 +0000
Message-ID: <242473.c1643393251@nixpkgs.nixlore.dev>
In-Reply-To: <242473@nixpkgs.nixlore.dev>
References: <242473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242473#issuecomment-1643393251
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke `nixosTests.boot.uefiCdrom` (stuck and times out), blocking `nixos-23.05*` channels.

I retried a few times on this merge's commit on different machines.  (And on the parent commit it succeeded.)  Hydra's build: https://hydra.nixos.org/build/228459270#tabs-buildsteps  EDIT: also, reverting this on latest 23.05 fixed the test for me.
