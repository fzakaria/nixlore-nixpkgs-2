From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cinnamon: make it possible to remove core packages
Date: Tue, 08 Nov 2022 08:55:37 +0000
Message-ID: <200167.c1306852735@nixpkgs.nixlore.dev>
In-Reply-To: <200167@nixpkgs.nixlore.dev>
References: <200167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200167#issuecomment-1306852735
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this is [reported in `#zh-cn:nixos.org`](https://matrix.to/#/!cacbMwUwsLZ6GKac:nichi.co/$ECjpqVmyu7-I07TYXlaAMJ13ixHsykcPeGdfz_BZdps?via=nixos.org&via=nichi.co&via=matrix.org) (in Chinese) long time ago :see_no_evil:

> - "既然有提供 cinnamon.excludePackages，那肯定是能用的"
> - "那现在就是不能用"

Note that some packages really should not be excluded, the current package set (cinnamon-common, cinnamon-screensaver, nemo, networkmanagerapplet) should be just enough to launch the shell. So this is how it looks like when you try to exclude everything:

Screenshot
https://user-images.githubusercontent.com/20080233/200518856-07cfa7fb-32af-4646-ab6a-adf53e932b06.png
