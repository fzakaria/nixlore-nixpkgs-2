From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jq installCheck failure on aarch64 cross-compile
Date: Fri, 12 May 2023 19:48:47 +0000
Message-ID: <230389.c1546212219@nixpkgs.nixlore.dev>
In-Reply-To: <230389@nixpkgs.nixlore.dev>
References: <230389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230389#issuecomment-1546212219
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

installCheckPhase is not run when build can't execute host so there's no issue

`pkgsCross.aarch64-multiplatform.jq` built on `x86_64-linux`
