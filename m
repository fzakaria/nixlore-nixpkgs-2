From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig 0.10.1: SIGILL on SSE4a instruction insertq
Date: Fri, 17 Feb 2023 03:07:23 +0000
Message-ID: <214356.c1434033884@nixpkgs.nixlore.dev>
In-Reply-To: <214356@nixpkgs.nixlore.dev>
References: <214356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214356#issuecomment-1434033884
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue discussed here (that the compiler builds themselves cannot be executed) has been fixed for Zig 0.10 and 0.9 in #215994 and #216736 respectively, but I'm going to be leaving this issue open (for now) due to the ongoing conversations. (We could also just move to #185665, *shrug*.)
