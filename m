From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Mon, 20 Jul 2020 22:34:32 +0000
Message-ID: <93327.c661391042@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-661391042
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect you mainly need a tool

I'm sorry we are still failing to communicate this: we expect nix to be that tool / incorporate that functionality. Only nix can create/enforce an official versioning standard, and until that happens no tool will have a canonical way search versions.

> some tool for that, e.g. this one 

The tool is a work-around and exists because a community member had the need so frequently, and the existing method fell so short, that they took the time to build and host an entire website as a make-shift solution which: doesn't search all packages, breaks on non-normal version methods, and breaks when versions are stored as derivations. Lazamar isn't the only one who took the time to create their own workaround, Matthew Bauer wrote a command line one thats more convenient, but it misses more versions than lazamar's tool. Having these tools as the pseudo-official solution really undermines the reliable development cycle I believe nix is trying to create.
