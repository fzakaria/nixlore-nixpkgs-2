From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: Fix release.nix tests evaluation
Date: Thu, 29 Sep 2022 18:47:20 +0000
Message-ID: <193485.c1262680086@nixpkgs.nixlore.dev>
In-Reply-To: <193485@nixpkgs.nixlore.dev>
References: <193485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193485#issuecomment-1262680086
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth This breaks numerous tests such as the kenrel tests:

```
❯ ~/Projects/nixpkgs-prs remotes/origin/linux-kernel-updates → nix-build nixos/tests/kernel-generic.nix -A linux_4_9 -A linux_4_19 -A linux_4_14 -A linux_4_14_hardened -j0
error: The option `machine' is used but not defined.
(use '--show-trace' to show detailed location information)
```
