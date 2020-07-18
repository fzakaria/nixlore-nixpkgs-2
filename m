From: "Mesabloo" <Mesabloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio USB adapter does not work with pulseaudio
Date: Sat, 18 Jul 2020 07:04:12 +0000
Message-ID: <93335.c660440371@nixpkgs.nixlore.dev>
In-Reply-To: <93335@nixpkgs.nixlore.dev>
References: <93335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93335#issuecomment-660440371
X-GitHub-Login: Mesabloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default package neither worked for me. I tried putting the full package to see whether it would work or not, which turned out not to be the case, unfortunately.

I have been able to reproduce this on a clean NixOS 20.03 install with only KDE and the sound enabled, on my other computer.
I also wanted to try directly in the graphical installer, just to see if it works, but haven't done it at the moment.

I don't think the issue comes from the adapter, as it correctly works elsewhere...


EDIT: I also included my `/etc/nixos/hardware-configuration.nix` in the issue just in case.
