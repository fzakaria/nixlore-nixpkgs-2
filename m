From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages_5_4_hardened.kernel: fix broken KConfig
Date: Wed, 31 May 2023 10:49:16 +0000
Message-ID: <235027.c1569959422@nixpkgs.nixlore.dev>
In-Reply-To: <235027@nixpkgs.nixlore.dev>
References: <235027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235027#issuecomment-1569959422
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated `linuxKernel.kernels` to match `linuxKernel.packages`, this should fix the remaining broken kernel builds.
Marked 4_14 and 4_19 as unbroken as well.

EDIT: the `linuxKernel.kernels` attributes were added in #134594, but I'm not sure why they are their own definition instead of aliasing `linuxKernel.packages.{attr}.kernel` so I've just updated their overrides to match.
