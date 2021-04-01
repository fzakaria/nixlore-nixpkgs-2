From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-unstable: 2021-03-10 -> 2021-03-29
Date: Thu, 01 Apr 2021 19:26:09 +0000
Message-ID: <117981.c812121717@nixpkgs.nixlore.dev>
In-Reply-To: <117981@nixpkgs.nixlore.dev>
References: <117981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117981#issuecomment-812121717
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, on master, the `nix flake info` command still exists:
```
./result/bin/nix flake info
warning: 'nix flake info' is a deprecated alias for 'nix flake metadata'
Resolved URL:  git+file:///home/lewo/repos/nixpkgs
Locked URL:    git+file:///home/lewo/repos/nixpkgs?ref=master&rev=f67748ecda572f0c2e627fec16ae4226614d29c6
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/ijfl8ngr7c465qri6b5gc5jxc3r6m395-source
Revision:      f67748ecda572f0c2e627fec16ae4226614d29c6
Revisions:     280289
Last modified: 2021-04-01 20:34:27
Inputs:
```
