From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_git.compiler-rt: fix build
Date: Thu, 23 Feb 2023 15:07:22 +0000
Message-ID: <217844.c1441947975@nixpkgs.nixlore.dev>
In-Reply-To: <217844@nixpkgs.nixlore.dev>
References: <217844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217844#issuecomment-1441947975
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been meaning to redo `llvmPackages_git` starting from `llvmPackages_15` once some of the remaining `llvmPackages_15` PRs go through (`llvmPackages_git` is missing a fair number of patches at this point I think) but merging this fix in the interim certainly doesn't hurt!

I might beat you to it. :) I'm trying to copy all the changes that were made to llvmPackages_15 over to _git — I didn't want to end up with a single blob of changes that were difficult to understand.  In future, it would probably make things easier to always make sure changes are added to _git at the same time as the latest LLVM.  (And in the further future, to have a common builder function…)
