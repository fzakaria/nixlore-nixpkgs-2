From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ can't boot with latest kernel 5.7.19
Date: Wed, 13 Jan 2021 11:00:23 +0000
Message-ID: <97064.c759373891@nixpkgs.nixlore.dev>
In-Reply-To: <97064@nixpkgs.nixlore.dev>
References: <97064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-759373891
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build includes u-boot 2021.01 and the patch to support the larger mainline kernels again: https://hydra.nixos.org/build/135056994
It should boot both on the Pi 3 and Pi 4.
