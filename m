From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headscale: 0.16.4 -> 0.17.0
Date: Thu, 01 Dec 2022 13:45:12 +0000
Message-ID: <203694.c1333791663@nixpkgs.nixlore.dev>
In-Reply-To: <203694@nixpkgs.nixlore.dev>
References: <203694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203694#issuecomment-1333791663
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have created a PR to get the noise into the changelog.

Thanks!

> it might be sensible to port the module over to the [RFC0042 Config Options](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)

Agreed! I was actually thinking about that, but thought it might be better suited for a follow-up PR. 

> As far as I can see, the old module, and 0.16.4 is in 22.11 release which then will stay compatible?

Think so. If we  don't backport it, 22.11 should keep the 0.16.4 and the corresponding older module.
