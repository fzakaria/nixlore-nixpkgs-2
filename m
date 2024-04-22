From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no linuxKernel.packages.linux_latest
Date: Mon, 22 Apr 2024 18:10:31 +0000
Message-ID: <260636.c2070492863@nixpkgs.nixlore.dev>
In-Reply-To: <260636@nixpkgs.nixlore.dev>
References: <260636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260636#issuecomment-2070492863
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense to me. Right now, I can't find any `linuxPackages_latest`. I can only find `linuxKernel.kernels.linux_xanmod_latest` and `linuxKernel.kernels.linux_latest_libre` on nixos search, no plain  `linuxKernel.kernels.linux_latest` as I'd expect, only `linuxKernel.kernels.linux_6_8` (all at least on 6.8.7) which will of course not keep up with 6.9 when it comes out.
