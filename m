From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Wed, 10 Feb 2021 13:03:25 +0000
Message-ID: <112145.c776691557@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-776691557
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe @primeos can have a look here?

I'm not using this module so unfortunately I cannot properly review this PR.

> Just needs to be noticed by maintainers that can merge it I suppose.

IMO pinging @NixOS/acme seems like a good idea (3 team members are Nixpkgs committers) and I'd also drop a comment on the PR for master (i.e. #106857) so that the original reviewers get a notification about the backport (a comment is required because only mentioning a PR creates a link in the web UI but doesn't generate a notification). Hope that helps.
