From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.8.1 -> 1.0.0
Date: Thu, 25 Aug 2022 13:05:59 +0000
Message-ID: <187978.c1227233175@nixpkgs.nixlore.dev>
In-Reply-To: <187978@nixpkgs.nixlore.dev>
References: <187978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1227233175
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes sense to me.
for bpftrace: https://github.com/iovisor/bpftrace/issues/2340
tl;dr -- the master branch there does build with bcc 0.25.0 as they removed the dependency on the problematic function, but it's a huge step from bpftrace 0.15.0 so I'm a bit reluctant to go with it unless they cut a new version tbh.
I also have a patch that fixes it for 0.15 before checking master branch was completely different, so we can go with that if that looks better...

Either approach should work fine with older libbpf as well, so no problem with doing that in another PR -- I'll open one once I get a reply from upstream about a new release.
