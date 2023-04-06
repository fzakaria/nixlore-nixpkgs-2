From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libraries missing from playonlinux's WINE
Date: Thu, 06 Apr 2023 08:00:43 +0000
Message-ID: <219126.c1498647712@nixpkgs.nixlore.dev>
In-Reply-To: <219126@nixpkgs.nixlore.dev>
References: <219126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219126#issuecomment-1498647712
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 I tried installing with that version, but it got stuck for half an hour trying to create a virtual drive. There's a few error messages in the console:

> /nix/store/6lc50yw9bkg1ncwphv7f8h4a5h2s9mql-playonlinux-4.4/share/playonlinux/lib/variables: line 33: 1584147 Aborted                 (core dumped) sudo -k 2> /dev/null

> cp: cannot create regular file '/home/username/.PlayOnLinux//tmp/check_dd_amd64.bz2': Permission denied

> Wine cannot find the FreeType font library.  To enable Wine to use TrueType fonts please install a version of FreeType greater than or equal to 2.0.5.
