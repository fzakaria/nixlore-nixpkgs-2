From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] samba: 4.17.7 -> 4.17.10
Date: Thu, 03 Aug 2023 11:24:14 +0000
Message-ID: <246092.c1663808671@nixpkgs.nixlore.dev>
In-Reply-To: <246092@nixpkgs.nixlore.dev>
References: <246092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246092#issuecomment-1663808671
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this broke build of libvlc on aarch64-linux, blocking the channel.
https://hydra.nixos.org/build/230258161#tabs-buildsteps
(I also reproduced the failure on the community machine.)

Notably, the samba version merged to nixpkgs master did not cause this:
https://hydra.nixos.org/build/229889399
