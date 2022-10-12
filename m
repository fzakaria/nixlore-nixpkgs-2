From: "EXtremeExploit" <EXtremeExploit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Wed, 12 Oct 2022 11:06:11 +0000
Message-ID: <195556.c1275984846@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1275984846
X-GitHub-Login: EXtremeExploit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

o/, the initial setup is intended to guide the new/noob user on installing the firmware, fonts, creating an user and all of that, if the error ONLY happens when using the initial setup and not when going to `File > Install Firmware`, then i can gladly make a PR to have the initial setup be compiler defined, although it should really be present on all distros, just in case, do you have the dependencies that are listen in the aur [PKGBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=vita3k-git) of this?, Still there are some other errors to fix like not being XDG compliant and all that stuff, but that may take some PRs to fix, like Vita3K/Vita3K/pull/2132. Which implements basic XDG variables atm. Thanks for the gdb backtrace, will check it out :+1:
