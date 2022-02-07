From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armTrustedFirmwareRK3399 (misc/arm-trusted-firmware/default.nix): incorrect license, should be unfreeRedistributable
Date: Mon, 07 Feb 2022 00:02:10 +0000
Message-ID: <148890.c1030945602@nixpkgs.nixlore.dev>
In-Reply-To: <148890@nixpkgs.nixlore.dev>
References: <148890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148890#issuecomment-1030945602
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the BSD license actually does require the distribution of source code, so it _could_ be correct that the binary blob is being licensed in the upstream repo under BSD-3.

AIUI: BSD-3 is very lax and doesn't do a whole bunch beyond permitting end-user redistribution - it doesn't require that source code is distributed alongside, or that you will actually even be able to install the modified binary (although you are permitted to modify it and distribute it).

Do you have a statement from upstream that this file is _not_ intended to be considered as licensed as BSD-3?
