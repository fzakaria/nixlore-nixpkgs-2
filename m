From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: 1.8.1 -> unstable-2021-04-11
Date: Fri, 25 Jun 2021 18:25:01 +0000
Message-ID: <128070.c868752834@nixpkgs.nixlore.dev>
In-Reply-To: <128070@nixpkgs.nixlore.dev>
References: <128070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128070#issuecomment-868752834
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not update to 1.8.2?
```./result/bin/apt-offline
Traceback (most recent call last):
  File "/nix/store/krmvw9bfm9kq2dqzcldvy6hbspvs2qg4-apt-offline-1.8.2/bin/.apt-offline-wrapped", line 26, in <module>
    from apt_offline_core.AptOfflineCoreLib import main
  File "/nix/store/krmvw9bfm9kq2dqzcldvy6hbspvs2qg4-apt-offline-1.8.2/lib/python3.8/site-packages/apt_offline_core/AptOfflineCoreLib.py", line 45, in <module>
    import apt
ModuleNotFoundError: No module named 'apt'
```
https://github.com/rickysarraf/apt-offline/pull/105#discussion_r388408315
