From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Tue, 09 Mar 2021 22:34:41 +0000
Message-ID: <94032.c794548073@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-794548073
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: the bsdtar issues, it looks like the [updated version of the AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=davinci-resolve#n108) is just running the installer binary with some flags. Obviously this becomes more difficult using Nix, but definitely shouldn't be impossible if we setup `LD_LIBRARY_PATH` correctly (or use patchelf).

As a result don't think not being able to use bsdtar should be much of an issue for further progress.
