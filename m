From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: binaries produced by writeHaskell are killed on startup
Date: Thu, 26 Aug 2021 16:50:12 +0000
Message-ID: <132660.c906576361@nixpkgs.nixlore.dev>
In-Reply-To: <132660@nixpkgs.nixlore.dev>
References: <132660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132660#issuecomment-906576361
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin hydra reports now:

```
dyld: malformed mach-o image: missing LC_DYSYMTAB
Abort trap: 6
```
