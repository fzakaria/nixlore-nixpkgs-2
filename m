From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have IOSurface depend on Libsystem rather than XPC
Date: Fri, 15 Apr 2022 08:25:27 +0000
Message-ID: <163052.c1099959436@nixpkgs.nixlore.dev>
In-Reply-To: <163052@nixpkgs.nixlore.dev>
References: <163052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163052#issuecomment-1099959436
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it would make sense to remove the path to `libSystem` (in general, the path to glibc) from `CPLUS_INCLUDE_PATH` in the clang wrapper. Or, alternatively, add `libcxx` to the beginning of `CPLUS_INCLUDE_PATH` instead of to the end.

/cc @cmm @Mic92, I saw both of you have worked on resolving these sorts of issues before, and I'd love your thoughts.
