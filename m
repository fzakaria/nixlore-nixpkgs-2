From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.1.1 -> 5.4.2
Date: Sun, 08 Aug 2021 08:42:04 +0000
Message-ID: <132325.c894763998@nixpkgs.nixlore.dev>
In-Reply-To: <132325@nixpkgs.nixlore.dev>
References: <132325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132325#issuecomment-894763998
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is working.

```
[nix-shell:~/.cache/nixpkgs-review/pr-132325]$ ./results/swift/bin/swift
Welcome to Swift version 5.4.2 (swift-5.4.2-RELEASE).
Type :help for assistance.
  1> import Foundation
  2> FileManager.`default`.contentsOfDirectory(atPath: "/")
$R0: [String] = 17 values {
  [0] = "root"
  [1] = "boot"
  [2] = "var"
  [3] = "home"
  [4] = "tmp"
  [5] = "proc"
  [6] = "usr"
  [7] = "etc"
  [8] = "srv"
  [9] = "bin"
  [10] = "dev"
  [11] = "opt"
  [12] = "lost+found"
  [13] = "media"
  [14] = "sys"
  [15] = "run"
  [16] = "nix"
}
```
