From: "scop" <scop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Sat, 02 Jan 2021 20:45:24 +0000
Message-ID: <107768.c753527444@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-753527444
X-GitHub-Login: scop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon the [POSIX.1-2001/pax](https://en.wikipedia.org/wiki/Tar_%28computing%29#POSIX.1-2001/pax) which supposedly standardizes UTF-8 filename handling, and will use the [tar-pax](https://www.gnu.org/software/automake/manual/html_node/List-of-Automake-options.html) automake option to generate such tarballs for future releases (see above commit), hopefully it doesn't break badly elsewhere.

I uploaded `bash-completion-2.11-pax.tar.xz` which is a local re-roll of the original 2.11.tar.xz to https://github.com/scop/bash-completion/releases/tag/2.11 more or less temporarily for testing, would appreciate of someone could check how the UTF-8 stuff looks in it in setups that have the problem with the original one.
