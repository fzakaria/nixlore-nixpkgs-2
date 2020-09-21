From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix test
Date: Mon, 21 Sep 2020 16:16:48 +0000
Message-ID: <97922.c696220169@nixpkgs.nixlore.dev>
In-Reply-To: <97922@nixpkgs.nixlore.dev>
References: <97922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97922#issuecomment-696220169
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking now, I don't think the test was "reliably broken".  [On Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.signal-desktop.x86_64-linux) it usually succeeds and even for me locally; it was just luck that it failed the first time when I tested this, unless I made some mistake.  All my builds and Hydra's should be sandboxed (except for fixed-output derivations but that's not this case).
