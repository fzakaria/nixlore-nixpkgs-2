From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc_multi: match output ordering of glibc
Date: Sun, 29 May 2022 16:41:05 +0000
Message-ID: <175305.c1140484430@nixpkgs.nixlore.dev>
In-Reply-To: <175305@nixpkgs.nixlore.dev>
References: <175305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175305#issuecomment-1140484430
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should drop `getLib` in this case (not add it, I mean), as I'd say that it would be easier to read, and the glibc exception is well-documented.  Though perhaps we might want to extend the docs to any libc; I checked that musl and the *-darwin `stdenv.cc.libc` don't even have any `.bin` output.
