From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.19 -> 6.0
Date: Tue, 18 Oct 2022 08:20:55 +0000
Message-ID: <194199.c1281997019@nixpkgs.nixlore.dev>
In-Reply-To: <194199@nixpkgs.nixlore.dev>
References: <194199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194199#issuecomment-1281997019
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various packages suffer from
> error: flexible array member 'foo::bar' not at end of 'struct baz'

as a consequence of https://github.com/torvalds/linux/commit/94dfc73e7cf4a31da66b8843f0b9283ddd6b8381

(I wasn't trying to judge if these compositions of structs were wrong in those particular cases due to not reserving any space for these arrays.)

- [x] virtualbox
  https://github.com/NixOS/nixpkgs/pull/196570
- [ ] adroid-tools
  https://github.com/NixOS/nixpkgs/pull/196146
- [x] `python3Packages.torch`
  https://github.com/NixOS/nixpkgs/pull/196571
- [x] `rr`
