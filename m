From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: fix build
Date: Tue, 05 Apr 2022 01:49:22 +0000
Message-ID: <166320.c1088188173@nixpkgs.nixlore.dev>
In-Reply-To: <166320@nixpkgs.nixlore.dev>
References: <166320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166320#issuecomment-1088188173
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works on my machine
```
[babbaj@nixos:~/nixpkgs]$ nix-build ./ -A jetbrains.clion
/nix/store/q73m2063xvl8wpy88f87x72fl3n0258s-clion-2021.3.3

[babbaj@nixos:~/nixpkgs]$ git log -1
commit 4dddff0976bc8d3ef077d81bc44f00796b49e395 (HEAD -> master, upstream/master)
Merge: 4561be30645 2817885f015
Author: Bernardo Meurer <bernardo@meurer.org>
Date:   Mon Apr 4 18:36:31 2022 -0700

    Merge pull request #167254 from lovesegfault/fix-mosh
    
    mosh: fix build on x86_64-linux
 ```
 also works with https://github.com/NixOS/nixpkgs/pull/166347 on unstable
