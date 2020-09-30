From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Wed, 30 Sep 2020 06:23:43 +0000
Message-ID: <99043.c701183392@nixpkgs.nixlore.dev>
In-Reply-To: <99043@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#issuecomment-701183392
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The official repo seems to be https://libvirt.org/git/libvirt.git so I changed it to that.

Go to https://libvirt.org/git/ and notice how it is a mirror of https://gitlab.com/libvirt/.

Please:
- Update `repositories.git`.
- Update `url` and `homepage` in the Python module.
- Update SysVirt in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix.
