From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: prune broken symlinks in `postFixup`
Date: Wed, 22 Feb 2023 01:41:56 +0000
Message-ID: <217322.c1439318294@nixpkgs.nixlore.dev>
In-Reply-To: <217322@nixpkgs.nixlore.dev>
References: <217322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217322#issuecomment-1439318294
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved the comment out of the script and into Nix as requested.

Also removed the PR stack information from the OP and rebased on master instead since it can be merged independently of the others.

If you do run `nixpkgs-review`, you may see unrelated errors the PR stack included fixes for:
- https://github.com/NixOS/nixpkgs/pull/217330
- https://github.com/NixOS/nixpkgs/pull/217333
