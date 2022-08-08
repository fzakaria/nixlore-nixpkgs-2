From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.django_4: 4.0.7 -> 4.1
Date: Mon, 08 Aug 2022 22:27:34 +0000
Message-ID: <185536.c1208682748@nixpkgs.nixlore.dev>
In-Reply-To: <185536@nixpkgs.nixlore.dev>
References: <185536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185536#issuecomment-1208682748
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt actually, it is an upstream dependency that doesn't play nice.
> I opened a bug report https://github.com/grantjenks/python-diskcache/issues/260 

Disable its tests using an override and see all of paperless tests also fail. Did not investigate further.
