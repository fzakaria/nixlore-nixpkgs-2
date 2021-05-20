From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix generated kubeconfig
Date: Thu, 20 May 2021 21:31:05 +0000
Message-ID: <123831.c845491103@nixpkgs.nixlore.dev>
In-Reply-To: <123831@nixpkgs.nixlore.dev>
References: <123831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123831#issuecomment-845491103
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second commit (forced-polished) completes the fix.

I tried on [my `kubenix`](https://github.com/blaggacao/kubenix) with `NIX_PATH="nixpkgs=/home/blaggacao/ghq/github.com/NixOS/nixpkgs" nix-build [...]` and the current checkout (together with a variant of https://github.com/NixOS/nixpkgs/pull/123741) let me past the issue subject of this PR.

> this there a way to validate the schema structure? some cue validate or something

Beyond my capacities, and probably beyond the scope of this (hot-)fix. :disappointed:
