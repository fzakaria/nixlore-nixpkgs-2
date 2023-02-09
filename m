From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cim: init at 5.1
Date: Thu, 09 Feb 2023 14:30:56 +0000
Message-ID: <211814.c1424280699@nixpkgs.nixlore.dev>
In-Reply-To: <211814@nixpkgs.nixlore.dev>
References: <211814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211814#issuecomment-1424280699
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce it on linux with attempts like `nix build .#legacyPackages.aarch64-linux.pkgsLLVM.gnu-cim` with `aarch64-linux` binfmt system emulation enabled. The package should build for darwin, at least v3.37 claimed it does. 

Should i simply mark it as broken on darwin, or is there any remote builder i can use?
