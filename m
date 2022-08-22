From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: 1.6.16 -> 1.6.18
Date: Mon, 22 Aug 2022 07:31:57 +0000
Message-ID: <183448.c1221963791@nixpkgs.nixlore.dev>
In-Reply-To: <183448@nixpkgs.nixlore.dev>
References: <183448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183448#issuecomment-1221963791
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit Is this output intended?
```
[nix-shell:~/.cache/nixpkgs-review/pr-183448]$ ./results/kubetail/bin/kubetail 
./results/kubetail/bin/kubetail: line 12: hash: : not found
kubectl is not installed
```
Or should kubectl be added as a dependency?
