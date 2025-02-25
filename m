From: "TotallyBuiltLinuxDistro" <TotallyBuiltLinuxDistro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Tue, 25 Feb 2025 01:56:34 +0000
Message-ID: <100861.c2680169646@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-2680169646
X-GitHub-Login: TotallyBuiltLinuxDistro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sourceforge.net/projects/totally-built-linux-distro/

src8,9 could not run 13.2 but src11 did.  it is NOT qt related it.  it is 100% having xorg i found.  all of the posts above are simply not the fact in this.

Qt is separate but integrated in Mathematica and doesn't use system Qt even if present.  Qt is always not at fault).  However Qt fails to load if your 'nix "xorg chain" isn't up to date.  (yes, past versions of MM can be gotten and do use X11 only or W95 or ?MAC only - if you downgrade - i would say 11.3 if using Xorg not XFree86, or previous if using XFree86)

the same is newly true of Mathematic 14 and (wayland xorg mesa update ?cairo? chain)

T.M.I.: Mathematia-4.x, with a few un-upgrades of minor distro files, still works well with the latest Xorg - if you know how ;)
