From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.wasi32.llvmPackages_{13,14}.libcxxabi: drop unappliable patch
Date: Mon, 21 Mar 2022 16:12:48 +0000
Message-ID: <165085.c1074096733@nixpkgs.nixlore.dev>
In-Reply-To: <165085@nixpkgs.nixlore.dev>
References: <165085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165085#issuecomment-1074096733
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When that is fixed we can surely move wasi32 to llvm 13. I think firefox is its only consumer within nixpkgs and I already tested wasm sandboxing still works with llvm 13 and the patch dropped.
