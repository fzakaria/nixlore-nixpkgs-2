From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfireApplications,wayfirePlugins: recurseIntoAttrs
Date: Mon, 08 Feb 2021 12:21:57 +0000
Message-ID: <112345.c775107926@nixpkgs.nixlore.dev>
In-Reply-To: <112345@nixpkgs.nixlore.dev>
References: <112345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112345#issuecomment-775107926
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hash mismatch in fixed-output derivation '/nix/store/lbyaykpqg15k20v18qvmmzyar7vdd3w6-source':                                                                                                wanted: sha256:1b22gymqfn0c49nf39676q5bj25rxab874iayiq31cmn14r30dyg
>   got:    sha256:0xdjrmpdwag2d7bhqa2iall0rdsqpzfgix279lp2zy1ldw9gzg1n
> cannot build derivation '/nix/store/0851b7lkx5lr9vp1x4xlg70rd1w0ka89-wcm-0.6.0.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/2hza3f77vm7flg5m2p1vjrq0lpy64xq0-env.drv': 1 dependencies couldn't be built

This will be fixed by #112326.
