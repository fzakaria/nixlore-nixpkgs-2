From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Fri, 17 Feb 2023 19:15:10 +0000
Message-ID: <215715.c1435121975@nixpkgs.nixlore.dev>
In-Reply-To: <215715@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#issuecomment-1435121975
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those do not have `strictDeps = true`, though?

[NixOS/nixpkgs@`8be7ab6` (#208537)](https://github.com/NixOS/nixpkgs/pull/208537/commits/8be7ab60b17f772b88358a8f1b6aeedd3306b13a)
> run tests with strictDeps

the ones using `testLib.runTest` are using strictDeps

EDIT disregard, they're testing the package which was not built with strictDeps, i'll add strictDeps
