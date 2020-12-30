From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools.debClosureGenerator: Fix non-determinism in dependency graph
Date: Wed, 30 Dec 2020 17:28:21 +0000
Message-ID: <107958.c752698679@nixpkgs.nixlore.dev>
In-Reply-To: <107958@nixpkgs.nixlore.dev>
References: <107958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107958#issuecomment-752698679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> nix-instantiate -E '(import <nixpkgs> {}).vmTools.diskImageFuns.ubuntu1804x86_64 {}'
> nix-store --delete /nix/store/*ubuntu-18.04-bionic-amd64.nix
> ```
I've run those commands 3 times and the output is deterministic for me. Am I missing something?
