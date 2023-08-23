From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ruamel-base: add pythonNamespaces to remove nspkg.pth file
Date: Wed, 23 Aug 2023 03:42:47 +0000
Message-ID: <250830.c1689234666@nixpkgs.nixlore.dev>
In-Reply-To: <250830@nixpkgs.nixlore.dev>
References: <250830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250830#issuecomment-1689234666
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Would it be possible given the number of rebuilds to [rebase this against staging](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging)? It's the policy to help manage risk and alleviate the pressure on the build infrastructure (and it does mean it will take a week or two for the change to make it back into unstable).

2. Adding a section about it to the documentation would be great! I can see perhaps underneath the "Setup hooks" section in the Python language section for now.

I verified that this fixes the build of `pre-commit-hook-ensure-sops`, which was the only one I knew currently that was affected by this issue on Hydra.
