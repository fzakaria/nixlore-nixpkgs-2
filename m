From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discussion about PIE and golang
Date: Sat, 21 Jan 2023 21:31:02 +0000
Message-ID: <211951.c1399336447@nixpkgs.nixlore.dev>
In-Reply-To: <211951@nixpkgs.nixlore.dev>
References: <211951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211951#issuecomment-1399336447
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  which is the case in pkgsMusl (but not in the normal glibc package set, since the pie hardening flag is disabled there).

Why is it enabled by default for musl? A quick grep through the repo shows that it's disabled in quite a few places for musl, seems like something that isn't `go` specific, shouldn't this be fixed in `stdenv` instead?
