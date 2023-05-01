From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarball job: tag both derivations as big-parallel
Date: Mon, 01 May 2023 08:22:29 +0000
Message-ID: <229132.c1529478254@nixpkgs.nixlore.dev>
In-Reply-To: <229132@nixpkgs.nixlore.dev>
References: <229132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229132#issuecomment-1529478254
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's not ideal, e.g. https://hydra.nixos.org/build/217914128#tabs-buildsteps was on a big-parallel machine and it was thrashing a lot, but at least it completed within an hour.  We'd just need some machine with more RAM.  (just 64G total for this one... and using `/nix/store` in RAM with swap on disk)
