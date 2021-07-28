From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] varnish: update & fix
Date: Wed, 28 Jul 2021 21:48:19 +0000
Message-ID: <131537.c888643632@nixpkgs.nixlore.dev>
In-Reply-To: <131537@nixpkgs.nixlore.dev>
References: <131537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131537#issuecomment-888643632
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! IMHO we can also backport this like it is to 21.05 due to the security implications. But the release notes changes should be for 21.05 then. What do you think?

We already have the patches fixing the security issue on the release branch now and upgrading from 6.3.x to 6.5.x is a breaking change IMO, so I'd rather not do it on the release branch.
