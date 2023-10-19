From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uboot-builder: allow setting specific dtb
Date: Thu, 19 Oct 2023 10:59:38 +0000
Message-ID: <169297.c1770573129@nixpkgs.nixlore.dev>
In-Reply-To: <169297@nixpkgs.nixlore.dev>
References: <169297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169297#issuecomment-1770573129
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this since the `boot.loader.raspberryPi` was deprecated in https://github.com/NixOS/nixpkgs/pull/241534

You should migrate to `boot.loader.generic-extlinux-compatible` and you can find some pointers in https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1764896962 while we figure out a better upgrade path which is being worked on at https://github.com/NixOS/nixpkgs/pull/261857
