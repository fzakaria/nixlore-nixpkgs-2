From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efivar: 37 -> 38, efibootmgr: 17 -> 18
Date: Sat, 12 Nov 2022 14:56:04 +0000
Message-ID: <198789.c1312499881@nixpkgs.nixlore.dev>
In-Reply-To: <198789@nixpkgs.nixlore.dev>
References: <198789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198789#issuecomment-1312499881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`efivar` suffers from a different `-Werror` on `i686-linux` (and any other common 32-bit platform probably), blocking `nixos-unstable` channel: https://hydra.nixos.org/build/198430706
