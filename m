From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.10.17 nvidia modules build failed
Date: Wed, 10 Mar 2021 03:52:12 +0000
Message-ID: <114075.c794828263@nixpkgs.nixlore.dev>
In-Reply-To: <114075@nixpkgs.nixlore.dev>
References: <114075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114075#issuecomment-794828263
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switch my `boot.kernelPackages` back to `pkgs.linuxPackages` from `pkgs.linuxPackages_latest`, then the upgrade succeeded.

Originally I used the latest kernel to ensure that all the devices are driven, not it seems that the default kernel version has already been OK.
