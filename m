From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade perforce packages: p4, p4v
Date: Thu, 05 May 2022 17:08:53 +0000
Message-ID: <110168.c1118844625@nixpkgs.nixlore.dev>
In-Reply-To: <110168@nixpkgs.nixlore.dev>
References: <110168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110168#issuecomment-1118844625
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

files that should not be in bin are in bin 
```
[nix-shell:~/.cache/nixpkgs-review/pr-110168]$ ls ./results/p4v/bin
p4admin  p4admin.bin  p4merge  p4merge.bin  p4v  p4v.bin  p4vc  qt.conf  QtWebEngineProcess
```
