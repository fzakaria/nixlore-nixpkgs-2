From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve swift packaging
Date: Sat, 19 Feb 2022 11:04:57 +0000
Message-ID: <160757.c1045992176@nixpkgs.nixlore.dev>
In-Reply-To: <160757@nixpkgs.nixlore.dev>
References: <160757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160757#issuecomment-1045992176
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple REPL works on x86_64 Linux.

```
$ results/swift/bin/swift
Welcome to Swift version 5.5.3 (swift-5.5.3-RELEASE).
Type :help for assistance.
  1> import Foundation
  2> FileManager.`default`.contentsOfDirectory(atPath: "/")
$R0: [String] = 20 values {
  ...
}
```
