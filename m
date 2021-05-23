From: "clickwir" <clickwir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma/wayland: pasting images does not work
Date: Sun, 23 May 2021 04:38:42 +0000
Message-ID: <122863.c846500824@nixpkgs.nixlore.dev>
In-Reply-To: <122863@nixpkgs.nixlore.dev>
References: <122863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122863#issuecomment-846500824
X-GitHub-Login: clickwir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure it's exactly the same problem, but mine sounds nearly identical. I believe the clipboard application is called Klipper.

Operating System: Kubuntu 21.04
KDE Plasma Version: 5.21.4
KDE Frameworks Version: 5.80.0
Qt Version: 5.15.2
Kernel Version: 5.11.0-16-generic
OS Type: 64-bit
Graphics Platform: Wayland
Processors: 12 × AMD Ryzen 5 5600X 6-Core Processor
Memory: 15.6 GiB of RAM
Graphics Processor: AMD Radeon ™ RX 460 Graphics

One thing I've noticed is if I mouse over the clipboard icon down by the time, it shows "0x0 0bpp". If I were to copy the text "machine", it would show "Clipboard contents: machine".

So it seems like it thinks there's an image, but it's size is zero and has zero bits per pixel. Also using Spectacle to get a screenshot.
