From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Thu, 24 Feb 2022 22:00:00 +0000
Message-ID: <156798.c1050306503@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#issuecomment-1050306503
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry slow response, some time AFK

> do you think backporting https://github.com/NixOS/nixpkgs/commit/7c21a5f6e54ece0fd74534ebf6663261bfaaf3a1 (or even this entire PR) would be reasonable?

It seems like just backporting the regression fix would have the smallest impact, but I'm new here so not sure what the guidelines are for backporting. I feel like a fix should definitely be backported since the regression was.

Also, didn't mean to steamroll @Enzime's request:

> Can you write a test case for the specific crash this fixes?

At least characterizing the crash seems like good process.
