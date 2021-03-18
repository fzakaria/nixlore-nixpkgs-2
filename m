From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] Staging
Date: Thu, 18 Mar 2021 15:07:05 +0000
Message-ID: <115394.c802004064@nixpkgs.nixlore.dev>
In-Reply-To: <115394@nixpkgs.nixlore.dev>
References: <115394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115394#issuecomment-802004064
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Hmm.. This builds fine:
```
nix-build '<nixpkgs>' -I https://github.com/NixOS/nixpkgs/archive/staging-20.09.tar.gz -A python37Packages.salmon-mail
```
(Not quite sure if that was the correct way to build on that branch though. But I built it also by explicitly setting that branch as my nixpkgs and got the same result.)

Or, well, it doesn't build it from source, just fetches from the cache, but then it has built just fine on hydra.
