From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: use a response file with llvm-ar
Date: Wed, 19 Jul 2023 05:10:20 +0000
Message-ID: <243683.c1641419350@nixpkgs.nixlore.dev>
In-Reply-To: <243683@nixpkgs.nixlore.dev>
References: <243683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243683#issuecomment-1641419350
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [log](https://hydra.nixos.org/build/228014239/nixlog/1/tail) says
```
LLVM ERROR: IO failure on output stream: No space left on device
```
so yes, that instance does look like it ran out of space ;-)

Let me retry the build 🤷🏽  Overall the nodejs impact of this PR looks very good on Hydra:
https://hydra.nixos.org/eval/1797621?filter=nodejs
