From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve support for the rr debugger in nixos containers
Date: Sun, 04 Oct 2020 15:39:22 +0000
Message-ID: <99535.c703273371@nixpkgs.nixlore.dev>
In-Reply-To: <99535@nixpkgs.nixlore.dev>
References: <99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99535#issuecomment-703273371
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some additional clarification: per https://github.com/mozilla/rr/issues/2696#issuecomment-702430986 and the following few posts, it seems to me that rr would not have it's syscall names in whatever is used by seccomp to resolve names to numbers.

@khuey can you perhaps elaborate a little on how this works? (or perhaps maybe on the systemd issue?)
I looked at section "2.3.5 seccomp" in https://arxiv.org/pdf/1705.05937.pdf but it's not clear to me what is going on here.

- [ ] I'd like to at some point have this better documented in rr documentation, or maybe in a wiki page.

Another thing I don't understand is why rr needs to go through the seccomp filtering at all if it's using this stuff internally?
