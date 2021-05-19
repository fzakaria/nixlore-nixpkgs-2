From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Wed, 19 May 2021 00:03:42 +0000
Message-ID: <101281.c843645454@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-843645454
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wih something similar here, I am using the gamepad via USB , before the config `hardware.steam-hardware.enable = true;` all software detected the control, and I was able to play without problems except for steam, which prevented me from using the big picture, after enabling this option I have the same behavior as steam for all applications, if I plug in the control it does not work until the next reboot.

Any suggestions on where to debug to understand why this behavior?

Dmesg and lsusb look ok.
