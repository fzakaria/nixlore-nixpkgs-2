From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-18
Date: Sun, 23 Apr 2023 14:11:53 +0000
Message-ID: <226795.c1519077139@nixpkgs.nixlore.dev>
In-Reply-To: <226795@nixpkgs.nixlore.dev>
References: <226795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226795#issuecomment-1519077139
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin is quite a mess: [no postgresql](https://hydra.nixos.org/build/216681345#tabs-buildsteps) (probably cycle among outputs) and [no ghc/haskell](https://hydra.nixos.org/build/216912533#tabs-buildsteps).  On other three platforms these build OK.

_I don't have access to an aarch64-darwin machine.  I don't want to spend time on darwin anyway._
