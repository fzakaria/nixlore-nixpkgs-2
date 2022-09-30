From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.33.0 -> 0.34.0
Date: Fri, 30 Sep 2022 17:48:14 +0000
Message-ID: <193341.c1263850529@nixpkgs.nixlore.dev>
In-Reply-To: <193341@nixpkgs.nixlore.dev>
References: <193341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193341#issuecomment-1263850529
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to hear that @andresilva and @IvarWithoutBones. Mind sharing some details about your environment/setup (os, distrib, etc.)?


Unfortunately [searching for `mallocgc` in the fzf repo ](https://github.com/junegunn/fzf/pulls?q=is%3Apr+is%3Aopen+mallocgc) did not yield any results…

The error messages seems to originate from [Go's `malloc.go`](https://github.com/golang/go/blob/master/src/runtime/malloc.go#L931)
