From: "sealor" <sealor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [pkgs.linux_rpi4] Out-of-date & cannot build.
Date: Thu, 16 Dec 2021 21:20:01 +0000
Message-ID: <141470.c996202318@nixpkgs.nixlore.dev>
In-Reply-To: <141470@nixpkgs.nixlore.dev>
References: <141470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141470#issuecomment-996202318
X-GitHub-Login: sealor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that I need to set `boot.initrd.includeDefaultModules = false;` in my `configuration.nix`. Now, my `nixos-rebuild switch` runs successfully.
Nevertheless IMHO this should be set automatically when using an RaspberryPi kernel.
