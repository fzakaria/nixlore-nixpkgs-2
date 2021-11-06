From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: include ldd and other scripts in cross-builds
Date: Sat, 06 Nov 2021 12:40:40 +0000
Message-ID: <144417.c962445859@nixpkgs.nixlore.dev>
In-Reply-To: <144417@nixpkgs.nixlore.dev>
References: <144417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144417#issuecomment-962445859
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One interesting improvement for the future could
be to split these scripts into a separate derivation and properly patch
their script interpreter (currently they are using impure /bin/sh).

That's what I've done for `mtrace` already since it requires Perl: https://github.com/NixOS/nixpkgs/pull/142799 :)
