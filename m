From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.so: $LIB dynamic linking tokens expand to lib instead of lib32 on 32bit
Date: Fri, 07 May 2021 18:05:15 +0000
Message-ID: <101597.c834662055@nixpkgs.nixlore.dev>
In-Reply-To: <101597@nixpkgs.nixlore.dev>
References: <101597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101597#issuecomment-834662055
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Hmm, I think the 32bit ld in "multi-lib stdenv" might still expand `$LIB` to lib, since it looks like it just creates a wrapper that combines the two builds: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/multi.nix, but I will try it out.
