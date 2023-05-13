From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linuxKernel.kernels: update
Date: Sat, 13 May 2023 21:09:53 +0000
Message-ID: <231352.c1546750235@nixpkgs.nixlore.dev>
In-Reply-To: <231352@nixpkgs.nixlore.dev>
References: <231352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231352#issuecomment-1546750235
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nixosTests.nfs3.simple` and thus is blocking `nixos-unstable-small` channel.  Example log: https://hydra.nixos.org/build/219683073

_On Hydra this coincided with `staging-next` merge, but I checked that this test fails on this PR's merge commit and succeeds on its parent._
