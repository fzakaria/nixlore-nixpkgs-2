From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Fri, 05 Feb 2021 07:12:07 +0000
Message-ID: <110571.c773842915@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-773842915
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang 11 is making the same change ([changelog](https://releases.llvm.org/11.0.0/tools/clang/docs/ReleaseNotes.html#modified-compiler-flags), [D75056](https://reviews.llvm.org/D75056)) so these changes shouldn't be restricted to GCC. I ran into this when working on `aarch64-darwin` which has a hydra job. It could be useful to pick through the set of new failures in the change from clang 10 to clang 11: https://hydra.nixos.org/eval/1646384?compare=1646102#tabs-now-fail.
