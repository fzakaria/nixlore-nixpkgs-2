From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 300x regression in binutils `strip` performance
Date: Sat, 10 Jul 2021 14:58:12 +0000
Message-ID: <129467.c877651117@nixpkgs.nixlore.dev>
In-Reply-To: <129467@nixpkgs.nixlore.dev>
References: <129467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129467#issuecomment-877651117
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the master commit

https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=956ea65cd707707c0f725930214cbc781367a831

directly won't compile, but the backport to the 2.36 series

https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=84fd26d8209e99fc3a432dd0b09b6c053de1ce65

will compile (provived in https://sourceware.org/bugzilla/show_bug.cgi?id=28058#c4).

The difference is `FALSE` vs `false` in boolean syntax.
