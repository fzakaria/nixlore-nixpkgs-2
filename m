From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.14.0 -> 0.15.0
Date: Wed, 05 Apr 2023 15:07:33 +0000
Message-ID: <224819.r1373134793@nixpkgs.nixlore.dev>
In-Reply-To: <224819@nixpkgs.nixlore.dev>
References: <224819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224819#pullrequestreview-1373134793
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please change your commit message to `kubectl-gadget: 0.14.0 -> 0.15.0` to be on par with the format outlined in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md :)

Changelog: https://github.com/inspektor-gadget/inspektor-gadget/releases/tag/v0.15.0

Also, the package builds, but the result is empty:
```bash
❯ nix-build -A kubectl-gadget
/nix/store/c9jyvl0wnlxgbq51s0djn64c735kiinx-kubectl-gadget-0.15.0

❯ tree /nix/store/c9jyvl0wnlxgbq51s0djn64c735kiinx-kubectl-gadget-0.15.0
/nix/store/c9jyvl0wnlxgbq51s0djn64c735kiinx-kubectl-gadget-0.15.0

0 directories, 0 files
```
---

Result of `nixpkgs-review pr 224819` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kubectl-gadget
