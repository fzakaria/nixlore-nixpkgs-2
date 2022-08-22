From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: 2.0 -> 2.1.0
Date: Mon, 22 Aug 2022 13:15:59 +0000
Message-ID: <183598.c1222347357@nixpkgs.nixlore.dev>
In-Reply-To: <183598@nixpkgs.nixlore.dev>
References: <183598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183598#issuecomment-1222347357
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some binaries need to get patched to work probably:
```
[nix-shell:~/.cache/nixpkgs-review/pr-183598]$ ./results/amazon-ec2-utils/bin/ec2-metadata 
bash: ./results/amazon-ec2-utils/bin/ec2-metadata: /bin/bash: bad interpreter: No such file or directory
```
