From: "fuzzypixelz" <fuzzypixelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undetected screen resolution
Date: Sat, 03 Apr 2021 21:52:12 +0000
Message-ID: <118423.c812930464@nixpkgs.nixlore.dev>
In-Reply-To: <118423@nixpkgs.nixlore.dev>
References: <118423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118423#issuecomment-812930464
X-GitHub-Login: fuzzypixelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are running X, try setting `services.xserver.dpi` to an appropriate value.
See https://www.sven.de/dpi/ for example.
However, according to the [Arch Wiki](https://wiki.archlinux.org/index.php/HiDPI), 

> For Xft.dpi, using integer multiples of 96 usually works best, e.g. 192 for 200% scaling.

Also, for GNOME/KDE and friends, there is usually a font scaling option in the settings.
