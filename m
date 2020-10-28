From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Wed, 28 Oct 2020 18:30:31 +0000
Message-ID: <101214.c718127187@nixpkgs.nixlore.dev>
In-Reply-To: <101214@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#issuecomment-718127187
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat it looks to me like a cherry pick with the commits that create/modify 8.10.2-binary.nix should be fine on 20.09, so you probably wont need an external PR? I've been watching staging-next on hydra, but it looks like it could be another day or two at its current pace..
