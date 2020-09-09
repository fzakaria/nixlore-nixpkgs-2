From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] castor, gitAndTools.git-interactive-rebase-tool, the-way: disable checks
Date: Wed, 09 Sep 2020 19:11:42 +0000
Message-ID: <97347.c689760473@nixpkgs.nixlore.dev>
In-Reply-To: <97347@nixpkgs.nixlore.dev>
References: <97347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97347#issuecomment-689760473
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `jwt-cli` is also failing because of the `--test-threads` argument: [Hydra log](https://hydra.nixos.org/build/126783964/nixlog/1).

I can disable checks and backport to 20.09 for ZHF, but I'm a little unclear are you not expecting the proper fix to land for 20.09?
