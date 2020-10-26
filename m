From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Mon, 26 Oct 2020 21:56:43 +0000
Message-ID: <101796.c716846150@nixpkgs.nixlore.dev>
In-Reply-To: <101796@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#issuecomment-716846150
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have some problems with udev rules, as I need to lauch tilp as root: `libusb couldn't open USB device /dev/bus/usb/001/007: Permission denied`.
`idVendor` and `idProduct` are right.
Do I need to restart udev somehow?
