From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] linuxPackages.bcc: fix build
Date: Sat, 18 Sep 2021 22:38:01 +0000
Message-ID: <138465.c922383556@nixpkgs.nixlore.dev>
In-Reply-To: <138465@nixpkgs.nixlore.dev>
References: <138465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138465#issuecomment-922383556
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense to have this in the meantime, I'm open to anything. I think this kind of problem will unfortunately keep poping up regularly...

I was working on a pahole/bcc/bpftrace update recently and forgot about it, so happy if others help with this stuff :)

Related: here's what debian did for this particular problem:
https://sources.debian.org/src/bpfcc/0.21.0+ds-1/debian/patches/0004-compat-defs.patch/

that might be another solution?
afaiu libbpf 0.4 itself compiles fine, and it's a bcc problem?
