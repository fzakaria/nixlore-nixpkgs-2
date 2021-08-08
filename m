From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.1.1 -> 5.4.2
Date: Sun, 08 Aug 2021 15:21:19 +0000
Message-ID: <132325.c894812977@nixpkgs.nixlore.dev>
In-Reply-To: <132325@nixpkgs.nixlore.dev>
References: <132325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132325#issuecomment-894812977
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that if we write a nix package that run `swift build` in `buildPhase`, it may result in the errors.  Maybe we should wrap `swift` (and `swiftc`?) with a wrapper that set `CC=${clang}/bin/clang`.  Anyway, it should be a separate pull request.
