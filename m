From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Tue, 23 Feb 2021 20:28:41 +0000
Message-ID: <114000.c784488950@nixpkgs.nixlore.dev>
In-Reply-To: <114000@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#issuecomment-784488950
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "NixOS" you see shortly at the start is from GRUB. So it boots in BIOS mode.

I'm not sure I follow, (sorry it is a bit tangentially off-topic) GRUB can be used, and is used, both with UEFI and Legacy boot.

* * *

As part of fedora's documentation, they list the [planned changes they had to make to GRUB](https://fedoraproject.org/wiki/Changes/HiddenGrubMenu), with a [user FAQ](https://hansdegoede.livejournal.com/19081.html).

So it should be perfectly usable with GRUB, if we bring in the required patches (assuming they are not in upstream, since development upstream is not quick).

* * *

@worldofpeace am I understanding right that this has only been verified and tested with systemd-boot?

Note that it is not an issue if it is the case. But it is something to know.
