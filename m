From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tarball job on Hydra eats too much RAM
Date: Mon, 24 Apr 2023 12:08:21 +0000
Message-ID: <227945.c1520035992@nixpkgs.nixlore.dev>
In-Reply-To: <227945@nixpkgs.nixlore.dev>
References: <227945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227945#issuecomment-1520035992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a stop-gap workaround I'd probably mark these two steps with `big-parallel` tag, which should bring back reliability at the expense of some idle CPUs.

These machines run 2 jobs only and have 64 GiB of physical RAM.  (I hope we always get the same amount of RAM or larger.)
