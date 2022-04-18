From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.20.5 -> 1.20.6
Date: Mon, 18 Apr 2022 19:53:23 +0000
Message-ID: <168740.c1101709148@nixpkgs.nixlore.dev>
In-Reply-To: <168740@nixpkgs.nixlore.dev>
References: <168740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168740#issuecomment-1101709148
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You shouldn't consider that the official tier list. It says "Non-normative description of platforms in November 2019." That was just what the tiers seemed like in November, 2019, which was meant to give context for what the tiers mean. I don't believe an official tier list ever got adopted.

Huh... Good to know.

Still, AFAIK `aarch64-darwin` is considered somewhat what would be a Tier 3 support: 

- Fixes to the compilation toolchains are expected.
- Updates might break builds on this platform.
- No channel-blocking jobs on Hydra.

Right? Or do we expect `aarch64-darwin` to be something that people will need to investigate issues even if not everyone have access to it?
