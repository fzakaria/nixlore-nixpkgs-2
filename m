From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.tensorboardx: 2.5.1 -> 2.6.2
Date: Thu, 10 Aug 2023 19:25:39 +0000
Message-ID: <248388.c1673786148@nixpkgs.nixlore.dev>
In-Reply-To: <248388@nixpkgs.nixlore.dev>
References: <248388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248388#issuecomment-1673786148
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` on x86_64 Linux:

```
4 packages marked as broken and skipped:
piper-train piper-train.dist python311Packages.elegy python311Packages.elegy.dist

2 packages failed to build:
python310Packages.elegy python310Packages.elegy.dist

8 packages built:
python310Packages.pytorch-lightning python310Packages.pytorch-lightning.dist python310Packages.tensorboardx python310Packages.tensorboardx.dist python311Packages.pytorch-lightning python311Packages.pytorch-lightning.dist python311Packages.tensorboardx python311Packages.tensorboardx.dist
```

`elegy` is failing because its dependencies are broken, unrelated to this PR.
