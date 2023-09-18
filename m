From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20230809 -> unstable-2023-09-16
Date: Mon, 18 Sep 2023 13:07:01 +0000
Message-ID: <255869.c1723372815@nixpkgs.nixlore.dev>
In-Reply-To: <255869@nixpkgs.nixlore.dev>
References: <255869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255869#issuecomment-1723372815
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I see that it's not particularly courteous, just stating that it's an unreleased version in bold is **not** a personal attack, nor is mentioning the fact that you committed it seemingly without review.

I'll buy "I thought it was a released version" in good faith, but let's just leave it at that. What really worries me right now is: Did we also break stable users? https://github.com/NixOS/nixpkgs/commit/9034b46dc4c7596a87ab837bb8a07ef2d887e8c7

> I removed the "unstable-" prefix intentionally to avoid breaking nixos-hardware. We should probably keep that part, at least.

I'm really not trying to be "I have no issues with ~~a 6800XT~~ my usage of nixos-hardware  here. Can you be more specific?", but do you think we could have that as a separate PR, that changes `update.sh`? This PR is really just about fixing a regression. I'd also be happy to revert to `20230804` in order to side-step this whole hassle.

Just expecting everybody to know about this dependency of nixos-hardware, and manually post-processing the output of `update.sh` does seem *very* brittle.

But if you insist on having the `unstable-` tag dropped from this, could you maybe describe the issues you're having with nixos-hardware, and why we can't / won't change nixos-hardware to correctly deal with unstable firmware releases?
