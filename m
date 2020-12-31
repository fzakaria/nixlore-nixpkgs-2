From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsteg: init at 0.2.2
Date: Thu, 31 Dec 2020 11:52:33 +0000
Message-ID: <107190.c752936840@nixpkgs.nixlore.dev>
In-Reply-To: <107190@nixpkgs.nixlore.dev>
References: <107190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107190#issuecomment-752936840
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, I'm confused.

In all-packages.nix,

```
/* The top-level package collection of nixpkgs.
 * It is sorted by categories corresponding to the folder names
 * in the /pkgs folder. Inside the categories packages are roughly
 * sorted by alphabet, but strict sorting has been long lost due
 * to merges. Please use the full-text search of your editor. ;)
```

To my understanding, sort by category (approx. folder) first, then sort by alphabet.
But the actual fact is that, sorted by either proprely (?? to my understanding), alphabet only or relevalence.
I think, one day, we need a branch to solve this.
