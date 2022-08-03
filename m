From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: Fix startup
Date: Wed, 03 Aug 2022 20:26:00 +0000
Message-ID: <184840.c1204438975@nixpkgs.nixlore.dev>
In-Reply-To: <184840@nixpkgs.nixlore.dev>
References: <184840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184840#issuecomment-1204438975
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes starting `caffeine-ng` 👍 
I can see that the program is double wrapped
```
[nix-shell:~/.cache/nixpkgs-review/pr-184840]$ ./results/caffeine-ng/bin/
caffeine                    .caffeine-wrapped           ..caffeine-wrapped-wrapped 
```
Would be cool if we can get this fixed 👀
