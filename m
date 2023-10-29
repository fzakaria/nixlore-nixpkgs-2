From: "aldoborrero" <aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llm (the Simon Willison one)
Date: Sun, 29 Oct 2023 12:03:23 +0000
Message-ID: <255320.c1784084861@nixpkgs.nixlore.dev>
In-Reply-To: <255320@nixpkgs.nixlore.dev>
References: <255320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255320#issuecomment-1784084861
X-GitHub-Login: aldoborrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, we get `sqlite-migrate` to be merged into `master`, I've been working [on this `branch`](https://github.com/aldoborrero/nixpkgs/commits/feat/llm-and-plugins/) that tries to have `llm` working with all the plugins.

[For now, it's on my fork as we depend on `sqlite-migrate`,](https://github.com/aldoborrero/nixpkgs/commits/feat/llm-and-plugins/) and once everything is stable we can later separate each commit on its own PR to `nixpkgs` (again I'll add proper credit to everyone involved).

Also, to keep @asimpson in the loop, [he was initially trying to package `llm` back in August (version 0.8)](https://github.com/NixOS/nixpkgs/pull/239048).
