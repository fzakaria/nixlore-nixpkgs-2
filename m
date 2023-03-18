From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sat, 18 Mar 2023 07:07:04 +0000
Message-ID: <209870.c1474754624@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1474754624
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I don't think we should merge the `release-small.nix` changes as they are.  The `-small` jobsets (would) get [expanded](https://hydra.nixos.org/eval/1792173#tabs-new) by almost 400 new jobs, most of which are totally unrelated to the gcc bootstrapping.
