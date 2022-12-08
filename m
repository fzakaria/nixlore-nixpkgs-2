From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix build on ARMv6
Date: Thu, 08 Dec 2022 21:05:18 +0000
Message-ID: <205176.c1343351022@nixpkgs.nixlore.dev>
In-Reply-To: <205176@nixpkgs.nixlore.dev>
References: <205176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205176#issuecomment-1343351022
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly off-topic, but anyone who is tempted to *just* change the `raspberryPi` platform to armv6k in Nixpkgs, it's probably not the right thing to do. We probably want to deprecate all "product-named" platforms entirely, and use the proper generic names.

As for reviewing the changes: I don't know enough about the details of compilers to judge.
