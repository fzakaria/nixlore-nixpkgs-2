From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse: fix path
Date: Sun, 26 Mar 2023 22:31:25 +0000
Message-ID: <223294.c1484244737@nixpkgs.nixlore.dev>
In-Reply-To: <223294@nixpkgs.nixlore.dev>
References: <223294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223294#issuecomment-1484244737
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current change description "fix path" leaves a lot to be desired. Even the PR description gives more information and ultimately I don't want us to rely on GitHub PRs for relevant information, when it can be put into commits.

In fact you don't even claim, that your change fits CONTRIBUTING.md.

Here is what I would propose, after actually looking at the change.

> nixos/synapse: Fix incorrect module path after it was moved
> 
> Fixes: 22f3d4e ("nixos: move matrix services into their category")

I really feel, that a high number of commit messages are falling short of being useful.
