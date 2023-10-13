From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayr: 0.26.1 -> 0.27.0
Date: Fri, 13 Oct 2023 22:15:21 +0000
Message-ID: <249258.c1762307583@nixpkgs.nixlore.dev>
In-Reply-To: <249258@nixpkgs.nixlore.dev>
References: <249258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249258#issuecomment-1762307583
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dont use swayr so maybe I used it wrong but I got:
> 
> ```
> .cache/nixpkgs-review/pr-249258 via ❄️  IMPURE (review-shell) 
> (ins)❌1 ❯ swayr tab-workspace exclude-floating 
> No such file or directory (os error 2)
> Error: "Command failed"
> ```
> 
> (running sway).

The binary `swayrd` has to be running

0.27.1 update https://github.com/NixOS/nixpkgs/pull/260953
