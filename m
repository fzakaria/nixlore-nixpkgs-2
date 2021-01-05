From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Tue, 05 Jan 2021 06:26:01 +0000
Message-ID: <107286.c754428767@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-754428767
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 107286` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package marked as broken and skipped:
> 1 package failed to build:
> 7 packages built:

Thanks. The fact that octaveFull fails to build while octave isn't is not a regression of this PR:

https://hydra.nixos.org/job/nixpkgs/nixpkgs-20.09-darwin/octaveFull.x86_64-darwin

So I merge this.
