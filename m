From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: skip dynamic linker for static binaries
Date: Sun, 27 Dec 2020 05:42:31 +0000
Message-ID: <107596.c751429253@nixpkgs.nixlore.dev>
In-Reply-To: <107596@nixpkgs.nixlore.dev>
References: <107596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107596#issuecomment-751429253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 what did you try to build? Can you disable the sandbox just for:

```console
$ nix-build -A tests.cc-wrapper -A tests.cc-wrapper-clang
```
