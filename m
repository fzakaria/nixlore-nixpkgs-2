From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merge aarch64-darwin into nixpkgs channels
Date: Fri, 06 May 2022 10:11:17 +0000
Message-ID: <171799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171799
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-unstable-aarch64-darwin, it seems to have similar ratio of failure compared to https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-21.11-darwin

I'd suggest we merge it into https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-22.XX-darwin and https://hydra.nixos.org/jobset/nixpkgs/trunk

I'm not sure what's the criteria and we can make a transition period to see if the resources on hydra is sufficient to preform the evaluation.

The benefit is that the users have to worry only about 2 instead of 4 channels to track successfully built binaries.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171799
