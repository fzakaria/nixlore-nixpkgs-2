From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Wed, 11 Jan 2023 01:04:47 +0000
Message-ID: <207758.c1378102452@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1378102452
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a couple of questions:

1. what is the usecase for `extraRules` and `extraDeletions` considering everything is manageable through `.tables` and thus handled automatically? Same thing for the `flushRulesets` option.
2. I guess we need to flag all the various modules that currently manipulate the firewall but assume `iptables`.
