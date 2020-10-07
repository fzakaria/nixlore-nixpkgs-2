From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: Add DNS resolver option
Date: Wed, 07 Oct 2020 11:29:59 +0000
Message-ID: <99948.c704873223@nixpkgs.nixlore.dev>
In-Reply-To: <99948@nixpkgs.nixlore.dev>
References: <99948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99948#issuecomment-704873223
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR!

Do you have some details on how the issue did surface for you? Just yesterday I filed a PR that fixed a race of ACME with local resolvers (#99901). Could this maybe also fix your issue?

That being said, there is no reason not to support the option you are proposing.

Overall :+1: to this.
