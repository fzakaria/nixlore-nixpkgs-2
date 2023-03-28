From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config: add buildPlatform attribute set
Date: Tue, 28 Mar 2023 15:55:59 +0000
Message-ID: <221624.c1487188262@nixpkgs.nixlore.dev>
In-Reply-To: <221624@nixpkgs.nixlore.dev>
References: <221624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221624#issuecomment-1487188262
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a big fan of this because it works around two pretty bad related flaws in Flakes that should be fixed instead:
- [Arguments can't be passed](https://github.com/NixOS/nix/issues/2861)
- [The problem with systems](https://github.com/NixOS/nix/issues/3843)
