From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 20:17:33 +0000
Message-ID: <243673.c1636878446@nixpkgs.nixlore.dev>
In-Reply-To: <243673@nixpkgs.nixlore.dev>
References: <243673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243673#issuecomment-1636878446
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cross-compilation (`pkgsCross.gnu64.linuxPackages.trelay` on aarch64-linux) fails: https://termbin.com/mvc1 Let me know if you need me to test anything since this requires cross-compiling the entire distro kernel

Hmm...
> make[1]: *** No rule to make target '/nix/store/s9g19mcasy6y28jayc9mwpwbwd5mkkpd-linux-x86_64-unknown-linux-gnu-6.1.38-dev/lib/modules/6.1.38/source/arch/arm64/Makefile'.  Stop.

I am not that familar with cross compiling, but the logs read like there is a Makefile missing, which seems to not be trelay's, 
If possible can you give me a overview of the directory tree? Something seems wrong here, and that doesnt seem to be a issue with source code
