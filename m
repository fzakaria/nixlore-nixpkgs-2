From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 92: routinator-0.6.4: 1 advisory [6.8]
Date: Thu, 08 Oct 2020 04:04:53 +0000
Message-ID: <96819.c705315987@nixpkgs.nixlore.dev>
In-Reply-To: <96819@nixpkgs.nixlore.dev>
References: <96819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96819#issuecomment-705315987
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to backport 0.8.0-rc1 (#99999) to [release-20.03](https://github.com/NixOS/nixpkgs/compare/release-20.03...0x4A6F:release-20.03-routinator?expand=1), but routinator doesn't build with our Rust version.
```
At least Rust version 1.42 is required.
Version 1.41.0 is used for building.
Build aborted.
```
