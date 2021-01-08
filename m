From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Fri, 08 Jan 2021 11:24:11 +0000
Message-ID: <95901.c756704618@nixpkgs.nixlore.dev>
In-Reply-To: <95901@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#issuecomment-756704618
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using a compiled language with static typing sounds like a good idea: the scripts are quite complex and a proper compiler could help.

:+1: For Python, optional static typing support (`mypy`) is good in nixpkgs, and that could be used e.g. in a NixOS test that doesn't increase the closure vs plain Python (we use mypy for Python scripts at work).

That is not to discourage the Rust approaches (good stuff!), but if I Python is something that can be agreed on easily, I'd that immediately vs waiting for e.g. another year for a potential Rust solution to be ready (we can still switch to something better afterwards).
