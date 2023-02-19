From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_15: reenable libclang_rt.profile-....a build on musl
Date: Sun, 19 Feb 2023 00:36:14 +0000
Message-ID: <217042.r1304681124@nixpkgs.nixlore.dev>
In-Reply-To: <217042@nixpkgs.nixlore.dev>
References: <217042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217042#pullrequestreview-1304681124
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ahh, sorry, I bungled this in https://github.com/rrbutani/nixpkgs/commit/8c4b8b5244c353c2696fd5818e52af172fcd89e2; thanks for the fix!

---

Definitely doesn't need to be part of this PR or anything but it'd be great to have a regression test for this!

I'm not sure the best way to go about adding one though; @yu-re-ka do you generally notice errors like this because those `compiler-rt` files are missing or does this manifest as link errors when you try to use `-fprofile-instr-generate` or something similar?

Edit: nvm, just saw in your original PR that this gets tested as part of the `pkgsMusl.firefox` build.

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
