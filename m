From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Mon, 19 Oct 2020 21:28:57 +0000
Message-ID: <100871.c712453073@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#issuecomment-712453073
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will need a way to change arbitrary settings (in particular, all the addresses in the config). [I wrote](https://git.sr.ht/~aasg/nixexprs/tree/master/modules/services/cluster/ipfs-cluster.nix) a module a while ago that uses the [environment variable overrides](https://cluster.ipfs.io/documentation/reference/configuration/#using-environment-variables-to-overwrite-configuration-values) to enable that while avoiding edits to `service.json`. On second thought you might be able to merge settings into it with something like jq's recursive merge operator as well.
