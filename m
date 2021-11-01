From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux 5.15
Date: Mon, 01 Nov 2021 09:10:08 +0000
Message-ID: <144079.c956059707@nixpkgs.nixlore.dev>
In-Reply-To: <144079@nixpkgs.nixlore.dev>
References: <144079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144079#issuecomment-956059707
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to evaluate - locally at least:

```
λ ma27 [~/Projects/nixpkgs] at  linux-5.15 ✔
→ lbmf nixos/tests/kernel-generic.nix -A linuxPackages_5_15                                                                                                                                            [a0e10eb992d]
error: attribute 'linuxPackages_5_15' missing

       at /home/ma27/Projects/nixpkgs/nixos/tests/kernel-generic.nix:26:14:

           25|   }) args);
           26|   kernels = {
             |              ^
           27|     inherit (pkgs)
(use '--show-trace' to show detailed location information)
```
