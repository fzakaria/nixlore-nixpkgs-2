From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sun, 23 May 2021 11:50:23 +0000
Message-ID: <89178.r666257604@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#pullrequestreview-666257604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Regarding the client certificate: Removing it doesn't affect whether traffic is encrypted or not. Since virtually no mailserver uses client certificates to authenticate the sending server, I don't see any use in them either. DKIM is used for that and is built on the same root of trust as TLS certificates: DNS.

Some people from [nixos-mailserver](https://gitlab.com/simple-nixos-mailserver/nixos-mailserver) should have a look at this.
cc @nlewo @andir @symphorien @petabyteboy

PS: Some line wrapping would be nice.
