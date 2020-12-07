From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Mon, 07 Dec 2020 05:25:44 +0000
Message-ID: <105777.c739672543@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-739672543
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I didn't want to introduce a build time dependency on python3 since the current nixos kernel builds fine without my patch. Was trying to find what config setting calls `bpf_helper_docs.py` but it turns out my current kernel config works fine without that workaround too.

I've ended up simplifying the `ld-config` line and dropping `bpf_helper_docs.py`.
