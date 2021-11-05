From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Fri, 05 Nov 2021 14:23:17 +0000
Message-ID: <144627.c961936717@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-961936717
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone into `maintainers/scripts/check-hydra-by-maintainer.nix` and added `--arch=aarch64-linux` which works

Although I get a bunch of `⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.` but manually checking https://hydra.nixos.org/eval/1719259?filter=afetch&compare=1719196&full=#tabs-still-succeed mostly looks fine. I guess we can discuss this further in another issue at some point
