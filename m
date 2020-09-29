From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Tue, 29 Sep 2020 00:15:10 +0000
Message-ID: <99043.r497979911@nixpkgs.nixlore.dev>
In-Reply-To: <99043@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#pullrequestreview-497979911
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please:
- Update `http://libvirt.org/` to `https://libvirt.org/` and `git://libvirt.org/libvirt.git` to `https://gitlab.com/libvirt/libvirt.git`.
- See if it works with `NIX_CFLAGS_COMPILE = "-fno-stack-protector";` removed.
- `"--with-runstatedir=/run" # TODO: remove when autoconf 1.70 is released` should say 2.70.
- See https://github.com/NixOS/nixpkgs/pull/85562
