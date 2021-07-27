From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5: add qtWrapAllExecutables flag, default for Darwin
Date: Tue, 27 Jul 2021 08:31:53 +0000
Message-ID: <131378.c887320680@nixpkgs.nixlore.dev>
In-Reply-To: <131378@nixpkgs.nixlore.dev>
References: <131378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131378#issuecomment-887320680
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this would also create wrappers for both existing wrappers and wrapped executables. Not sure what implications that would have. Another issue could be if file has executable bit set by accident.

Can we try to detect Mach-O and ELF in some other way? `stdenv` already ships with `isELF()` function.
