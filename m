From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.8.1 -> 1.0.0
Date: Thu, 25 Aug 2022 11:16:46 +0000
Message-ID: <187978.c1227122103@nixpkgs.nixlore.dev>
In-Reply-To: <187978@nixpkgs.nixlore.dev>
References: <187978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1227122103
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple packages have issues building, apparently:
- [x] `knot-dns`: that's for myself and upstream colleagues, ~WIP~ ready now, needs just trivial change in nix expression
- [x] `pahole`
- [x] `bcc` + `bpftrace` fixed by PR https://github.com/NixOS/nixpkgs/pull/189078
- [ ] `suricata`: not released upstream yet
  https://github.com/OISF/suricata/pull/7870#issuecomment-1253869266
- [ ] `systemd` broken after PR #187714
  Upstream support is WIP:  https://github.com/systemd/systemd/issues/24464
