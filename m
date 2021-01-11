From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules-closure.sh: don't fail if firmware is missing
Date: Mon, 11 Jan 2021 21:34:37 +0000
Message-ID: <109030.c758239515@nixpkgs.nixlore.dev>
In-Reply-To: <109030@nixpkgs.nixlore.dev>
References: <109030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109030#issuecomment-758239515
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like better solution would be to set `CONFIG_USB_XHCI_PCI_RENESAS` to no or to include the firmware.

Nevermind this doesn't work.
