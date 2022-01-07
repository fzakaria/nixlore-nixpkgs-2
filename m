From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa backporting
Date: Fri, 07 Jan 2022 22:19:17 +0000
Message-ID: <153859.c1007783020@nixpkgs.nixlore.dev>
In-Reply-To: <153859@nixpkgs.nixlore.dev>
References: <153859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153859#issuecomment-1007783020
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for what @vcunat said. IIRC we never backported anything but patch releases for Mesa as each release series comes with different regressions.

@engblom and in any case this issue would need much more information: Which drivers(/GPUs) in combination with which applications are affected and links to upstream bug reports (or e.g. to other distros if they're taking any action). GPU driver bugs are annoying but unfortunately they're just way too common nowadays... :o (off-topic: thanks to the `i915` module I've switched back to LTS kernels).
**Edit:** Oh and please always ping the package maintainers.

Anyway, NixOS 21.11 currently uses Mesa 21.2.5 so we could consider backporting version 21.2.6 if that would help: https://docs.mesa3d.org/relnotes/21.2.6.html
