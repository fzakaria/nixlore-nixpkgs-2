From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Sun, 13 Jun 2021 03:12:42 +0000
Message-ID: <113940.c860144054@nixpkgs.nixlore.dev>
In-Reply-To: <113940@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#issuecomment-860144054
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse can you take a look at the service?

@SuperSandro2000 I have looked a few times and I keep thinking we need someone who understands the software being packaged to give a meaningful review. Unfortunately, I think the time required to build that understanding is a bit too high for me to commit to as a casual contributor/reviewer to nixpkgs.

A few questions/comments I think worth mentioning:
- With this PR the module becomes so complex it probably would earn the rank of most difficult module to understand in all of NixOS.
- I wonder if/how other distros are effectively packaging this software when they don't have the power of a scripting language to generate OS configuration.
- What role, **if any**, might `systemd` template units provide in simplifying this module?
- If the module needs to be this complex does this module belong actually belong in NUR instead of nixpkgs?
