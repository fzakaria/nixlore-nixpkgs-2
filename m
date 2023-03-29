From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] glibc: 2.35-224 -> 2.37-8
Date: Wed, 29 Mar 2023 07:32:21 +0000
Message-ID: <188492.c1488085130@nixpkgs.nixlore.dev>
In-Reply-To: <188492@nixpkgs.nixlore.dev>
References: <188492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1488085130
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebased `upstream/staging` from last evening into this branch and ensured that all fixes that are now on this branch are still valid.

Latest `staging` isn't generally a great base for looking at regressions on Hydra, because you're mixing staging's regressions (often not yet known at that point) with the PR's regressions.
