From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.exfat-nofuse: 2019-09-06 -> 2020-04-15
Date: Thu, 17 Sep 2020 20:19:51 +0000
Message-ID: <97577.c694477369@nixpkgs.nixlore.dev>
In-Reply-To: <97577@nixpkgs.nixlore.dev>
References: <97577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97577#issuecomment-694477369
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change doesn't work with any system using `boot.kernelPackages = pkgs.linuxPackages_latest;` -  the assertion is triggered, with no mention of `exfat` in the config which i've also tested with a minimal live-cd config to ensure i'm not messing things up in my config
