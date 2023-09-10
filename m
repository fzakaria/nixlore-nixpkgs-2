From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add list-generations
Date: Sun, 10 Sep 2023 12:03:42 +0000
Message-ID: <250501.c1712795953@nixpkgs.nixlore.dev>
In-Reply-To: <250501@nixpkgs.nixlore.dev>
References: <250501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250501#issuecomment-1712795953
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 and @xaverdh - you already reviewed an outdated version of this as part of #105910 a long time ago. Do you want to have a look at it in this cleaner form (and with only a single feature per PR)? Not sure if Eelco also should be involved, or if that was more focused on the second feature (switching to a specific generation) that aroused his interest.

Obviously all commits should be squashed before merging. I just left them like this for now for better reviewability/transparency.

Sidenote: with many generations this is relatively slow right now (60 generations = ~10s), but with the next `jq`-version from #246515 there is roughly a 3x performance increase, so it becomes at least sort of responsive... I wonder how I can reduce the number of `jq`-calls or which other performance improvements I can make further 🤔
