From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15.118 NPE / memory fault in amdgpu (breaks system)
Date: Wed, 28 Jun 2023 18:54:12 +0000
Message-ID: <240017.c1611918739@nixpkgs.nixlore.dev>
In-Reply-To: <240017@nixpkgs.nixlore.dev>
References: <240017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240017#issuecomment-1611918739
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix should be in the next round of stable kernels.  That means we can expect them to show up in stable kernels in about a week.  I'd merge a PR to backport the patch if somebody is motivated to have it sooner.  Alternatively, use Linux 6.1 or 6.3.

https://lore.kernel.org/stable/20230628111636.23300-1-mario.limonciello@amd.com/
