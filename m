From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_git.compiler-rt: fix build
Date: Thu, 23 Feb 2023 15:26:03 +0000
Message-ID: <217844.c1441976320@nixpkgs.nixlore.dev>
In-Reply-To: <217844@nixpkgs.nixlore.dev>
References: <217844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217844#issuecomment-1441976320
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might beat you to it. :) I'm trying to copy all the changes that were made to llvmPackages_15 over to _git — I didn't want to end up with a single blob of changes that were difficult to understand.

Sounds good! 🙂

Locally I've got `llvmPackages_git` updated to LLVM 16.0.0RC1 but not yet working (still working through build errors..); I don't think I'll have time to get it ready at least the weekend anyways but regardless, I'll hold off on opening a PR until `llvmPackages_git` is caught up.

> In future, it would probably make things easier to always make sure changes are added to _git at the same time as the latest LLVM.

Definitely; I kind of gave up on it in the `llvmPackages_15` PR because `_git` was already pretty far gone at that point but I totally see the value in `_git` having a comprehensive commit history.

---

Please let me know if I can help in any way! Between the changes in #194634 and all the other PRs listed there I think there's lots that `llvmPackages_git` is missing.
