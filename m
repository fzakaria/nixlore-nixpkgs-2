From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatext: 1.176.0 -> 1.177.0
Date: Fri, 18 Nov 2022 13:56:27 +0000
Message-ID: <201742.r1186140282@nixpkgs.nixlore.dev>
In-Reply-To: <201742@nixpkgs.nixlore.dev>
References: <201742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201742#pullrequestreview-1186140282
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`cudatext-gtk` is broken. Most probably some dependency has not been released yet. Let's wait for next bump.
```
cudatext> atsynedit.pas(10271) Fatal: (10026) There were 1 errors compiling module, stopping
cudatext> Fatal: (1018) Compilation aborted
cudatext> Error: /nix/store/fs6wwxcn6y2zlq21gz360hpkbzr8xhf3-fpc-3.2.2/bin/ppcx64 returned an error exitcode
cudatext> Error: (lazarus) Compile package atsynedit_package 2.10: stopped with exit code 1
cudatext> Error: (lazbuild) atsynedit_package 2.10 compilation failed
```
