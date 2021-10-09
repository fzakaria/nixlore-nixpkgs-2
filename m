From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd needs clock_adjtime in seccomp.patch
Date: Sat, 09 Oct 2021 17:23:30 +0000
Message-ID: <140996.c939331117@nixpkgs.nixlore.dev>
In-Reply-To: <140996@nixpkgs.nixlore.dev>
References: <140996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140996#issuecomment-939331117
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did it take this long for this to percolate downstream

Maybe --enable-libseccomp isn't used by many. At least, CentOS, Slackware, Arch and Debian don't seem to use it. See
https://git.centos.org/rpms/ntp/blob/c7/f/SPECS/ntp.spec
http://ftp.tu-chemnitz.de/pub/linux/slackware/slackware64-current/source/n/ntp/ntp.SlackBuild
https://github.com/archlinux/svntogit-packages/blob/packages/ntp/trunk/PKGBUILD
https://salsa.debian.org/pkg-ntp-team/ntp/-/blob/master/debian/rules

> My actual inclination, in light of all this, is not to add another patch to ntpd, it's to turn off seccomp support for ntpd entirely

Fine for me.
