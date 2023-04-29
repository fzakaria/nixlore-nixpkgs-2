From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wandb: disable more tests
Date: Sat, 29 Apr 2023 00:27:26 +0000
Message-ID: <228803.c1528302141@nixpkgs.nixlore.dev>
In-Reply-To: <228803@nixpkgs.nixlore.dev>
References: <228803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228803#issuecomment-1528302141
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine for me on x86_64-linux:
```
sam.ainsworth in 🌐 cs-tze7x4cv-extreme-homedir-725883 in nixpkgs on  master [$?] on ☁️  sam.ainsworth@getcruise.com took 25m8s
❯ git log -1
commit 770f6182ac3084eb9ed836e1f34fce0595c905db (HEAD -> master, upstream/master, upstream/HEAD)
Merge: d3ccbe1e550 e24518ef591
Author: Weijia Wang <9713184+wegank@users.noreply.github.com>
Date:   Sat Apr 29 02:38:44 2023 +0300

    Merge pull request #228796 from dritter/update-jetbrains2

    jetbrains: 2023.1 -> 2023.1.2

sam.ainsworth in 🌐 cs-tze7x4cv-extreme-homedir-725883 in nixpkgs on  master [$?] on ☁️  sam.ainsworth@getcruise.com
❯ nix-build -A python3Packages.wandb
/nix/store/0liblfis25kgzf0dabmi8a6ddz7v26m1-python3.10-wandb-0.15.0
```
Perhaps i'm missing something?
