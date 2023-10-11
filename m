From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Wed, 11 Oct 2023 19:23:19 +0000
Message-ID: <255547.c1758385690@nixpkgs.nixlore.dev>
In-Reply-To: <255547@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#issuecomment-1758385690
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already a massive improvement as you now don't have to override the whole generated file to get what you need.

> For the record: I'm still not entirely happy about the `order` option, but I don't think it matters very much, these options will be marked as experimental

The main issue is being sure that the order is always the same no matter what. As a user, saying that rule A needs to be after rule B is not sufficient enough. Perhaps the `order` being described as an int is not enough. We could also imagine asking the user for an ordered list that contains the order they want their rules in.

I'm very happy to see this making some progress, and am excited to see the next steps!
