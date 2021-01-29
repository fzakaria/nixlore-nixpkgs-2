From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Fri, 29 Jan 2021 10:53:14 +0000
Message-ID: <110184.c769732366@nixpkgs.nixlore.dev>
In-Reply-To: <110184@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#issuecomment-769732366
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching in a reference to repr in the dune file fixes this issue, but there are further incompatibilities with irmin 2.3.0 breaking the build.

I'm uncertain what to do about this since we can't update `wodan` to current master as it depends on a fork of `mirage-block` which creates additional packaging problems. So even if this gets fixed on master it doesn't really help us.

I'm half-tempted to mark `wodan-irmin` as broken and wait this out?
