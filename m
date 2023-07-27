From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.{mba6x_bl,rtl8812au,rtl8821au,.rtl88x2bu,lttng-modules}: update to latest version
Date: Thu, 27 Jul 2023 13:00:23 +0000
Message-ID: <244620.c1653576652@nixpkgs.nixlore.dev>
In-Reply-To: <244620@nixpkgs.nixlore.dev>
References: <244620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244620#issuecomment-1653576652
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the backport! `/nix/store/wysqajhjgqnv8bmsn6pxspdvxxpi4rwg-rtl88x2bu-6.1.41-unstable-2023-07-20.drv` fails to build locally though, as it does on Hydra.

I'll try to change the kernel to 6.4 to 5.15, as the hydra run for these kernel versions succeeded.


--> reverting to 5_15 worked fine
