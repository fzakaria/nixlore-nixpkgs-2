From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: clean up usages of `cp -n`
Date: Tue, 06 Jun 2023 01:55:28 +0000
Message-ID: <236109.c1577775112@nixpkgs.nixlore.dev>
In-Reply-To: <236109@nixpkgs.nixlore.dev>
References: <236109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236109#issuecomment-1577775112
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we don't put `ckProfiler` into it's own output, or just include it in the main output, yes it will hit the output limit.

I looked through the hydra history though and none of the failures were because of the output limit? There were some output limit errors indirectly from rocm-llvm though: https://hydra.nixos.org/build/200097303.

I think I might just be completely missing some context.
