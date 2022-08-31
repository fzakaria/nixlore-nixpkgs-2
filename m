From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.8.1 -> 1.0.0
Date: Wed, 31 Aug 2022 07:14:41 +0000
Message-ID: <187978.c1232552621@nixpkgs.nixlore.dev>
In-Reply-To: <187978@nixpkgs.nixlore.dev>
References: <187978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1232552621
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpftrace 0.16.0 got released just now so opened https://github.com/NixOS/nixpkgs/pull/189078 for it. It works with older libbpf as expected, so can be done separately and we'll just have to rebase.

That leaves knot-dns, systemd (just replied in that issue, thanks @veehaitch ) and.. suricata ?
@magenbluten (suricata maintainer) as he wasn't part of this issue until now.
Unless we want to just leave both as previously suggested and move forward; I don't need anything in libbpf 1.0 at this point.
