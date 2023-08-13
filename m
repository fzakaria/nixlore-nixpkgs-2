From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: backport fix for missing newlines
Date: Sun, 13 Aug 2023 11:22:45 +0000
Message-ID: <248742.c1676326504@nixpkgs.nixlore.dev>
In-Reply-To: <248742@nixpkgs.nixlore.dev>
References: <248742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248742#issuecomment-1676326504
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No hard feelings -- and I happen to not have any objection to this change anyway (thanks @trofi for tracking the root cause, filing the bug upstream, etc.!). The only thing I'd have done differently is get the reproducer added to nixos/tests/sudo.nix, but I'm just going to do this in a follow-up PR instead.

In general when there is an active maintainer I think they should always be involved in reviewing PRs - they're often the ones who will have to deal with the consequences, and they're the ones who know what best to check to validate changes.

It's not even a case of "back from holiday" here fwiw, I was out for a total of 8h yesterday (a weekend day), and I'd seen and read the bug report + fix PR on my phone as it happened. I don't think there was any particular emergency either. Unfortunately this is a case where nixpkgs has again 0 guidelines for what's proper etiquette. It doesn't help that some packages have maintainers listed that are completely inactive (including this one - eelco hasn't maintained this package for years, afaict).

cc @zimbatm who seems interested in non-technical problems in the nix* ecosystem
