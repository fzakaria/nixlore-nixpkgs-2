From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey: use the same LLVM as rustc
Date: Tue, 22 Mar 2022 18:32:39 +0000
Message-ID: <165307.c1075486739@nixpkgs.nixlore.dev>
In-Reply-To: <165307@nixpkgs.nixlore.dev>
References: <165307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165307#issuecomment-1075486739
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc is using LLVM 13 now though, and rustc is normally what causes a second LLVM to be built, since spidermonkey depends on it. Perhaps we should use `rustc.llvmPackages.llvm`?
