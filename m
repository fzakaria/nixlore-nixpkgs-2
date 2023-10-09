From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-tools: don't mount /proc into `proot`
Date: Mon, 09 Oct 2023 07:08:15 +0000
Message-ID: <254517.c1752450430@nixpkgs.nixlore.dev>
In-Reply-To: <254517@nixpkgs.nixlore.dev>
References: <254517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254517#issuecomment-1752450430
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @Avimitin

Given that the _build_ fails depending on the platform when /proc is mounted I don't know a good way to test the behavior with or without mounting.

@Avimitin If it's important for you to have this changed applied I suggest using a version of `streamLayeredImage` that doesn't do mounting outside of `nixpkgs` is probably the easiest way to go about solving the immediate issue.

I'm closing this PR. If this is relevant for someone, feel free to open a new PR based on this change.
