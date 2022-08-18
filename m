From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: add SAML `providerName` option.
Date: Thu, 18 Aug 2022 18:26:59 +0000
Message-ID: <187246.c1219802450@nixpkgs.nixlore.dev>
In-Reply-To: <187246@nixpkgs.nixlore.dev>
References: <187246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187246#issuecomment-1219802450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The module is inconstistent with the rest of NixOS because some options are documented but others not. I would prefer to remove all the options in `settings` and simply refer to upstream documentation for the release, but it's not a no-go for me.

Well, partly. Hedgedoc has a few to many options but it is normal for freeform settings to define some key settings so that they are searchable. Also the same option is already defined for ldap.
