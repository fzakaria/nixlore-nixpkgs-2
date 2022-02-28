From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Mon, 28 Feb 2022 15:18:14 +0000
Message-ID: <158716.c1054361628@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1054361628
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens yes, I understand, but the problem is that it seems like `plasma-mobile-gear` in nixpkgs is currently in a pkgscope named only `plasma-mobile`, taking up the name that would contain the former plasma-phone-components, so we can't just rename it to `plasma-mobile` without also renaming the mobile-gear scope (and risking breaking a lot of things).
Ideally, I'd like some plasma-mobile/gear maintainer to step in and help us rename these packages with minimum breakage.
Until that, plasma5 is stuck and can't bump to 5.24.1+
