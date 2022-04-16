From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase: add support for Amazon Redshift
Date: Sat, 16 Apr 2022 17:15:20 +0000
Message-ID: <150966.c1100712097@nixpkgs.nixlore.dev>
In-Reply-To: <150966@nixpkgs.nixlore.dev>
References: <150966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150966#issuecomment-1100712097
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use it and I don't recall contributing to this package, but it looks fine, apart from using `_` in the attribute name instead of `-`. `-` is encouraged in packages names and attribute names, except where it indicates a variant, like `_headless` or a version class like `_unstable` or `_3`. This hasn't been applied consistently before, fwiw.
