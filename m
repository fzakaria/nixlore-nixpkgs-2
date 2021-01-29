From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC in pkgsCross.armhf-embedded does not build
Date: Fri, 29 Jan 2021 07:54:04 +0000
Message-ID: <96921.c769642350@nixpkgs.nixlore.dev>
In-Reply-To: <96921@nixpkgs.nixlore.dev>
References: <96921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96921#issuecomment-769642350
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres It seems so! I am having some success compiling with `-with-arch=armv5t --with-fpu=vfp` as suggested in [83105](https://www.mail-archive.com/gcc-bugs@gcc.gnu.org/msg552339.html).
