From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.60.0 -> 1.61.0
Date: Sat, 21 May 2022 10:43:04 +0000
Message-ID: <173631.c1133598117@nixpkgs.nixlore.dev>
In-Reply-To: <173631@nixpkgs.nixlore.dev>
References: <173631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173631#issuecomment-1133598117
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official place for build failures that are not related to any PR would be creating a seperate issue for that (title could be "lua does not build on aarch64-darwin").
Maybe do each package on master first, and then if it builds on master test it on this branch?  That could save you a lot of build time, because you don't even have to attempt to build those that already failed on master with this PR. And prevents noise in the PR.
