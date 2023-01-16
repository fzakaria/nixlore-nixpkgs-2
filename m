From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: drop unused auto* dependencies
Date: Mon, 16 Jan 2023 20:01:13 +0000
Message-ID: <210118.c1384496373@nixpkgs.nixlore.dev>
In-Reply-To: <210118@nixpkgs.nixlore.dev>
References: <210118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210118#issuecomment-1384496373
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seem to break build on aarch64 for me.
```
help2man: can't get `--help' info from libtoolize
Try `--no-discard-stderr' if option outputs to stderr
WARNING: 'help2man' is missing on your system.
         You should only need it if you modified a dependency of a man page.
         You may want to install the GNU Help2man package:
         <https://www.gnu.org/software/help2man/>
```
@amjoseph-nixpkgs is that something you are tackling as part of gcc11 for aarch64?
