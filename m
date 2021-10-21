From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable parallel builds by default (at least `enableParallelBuilding = true`)
Date: Thu, 21 Oct 2021 23:04:36 +0000
Message-ID: <142338.c949064628@nixpkgs.nixlore.dev>
In-Reply-To: <142338@nixpkgs.nixlore.dev>
References: <142338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142338#issuecomment-949064628
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be worth checking out the comments of packages that disable it 
```
rg -SpL -C 1 'enableParallelBuilding = false;' | less -RF
```
