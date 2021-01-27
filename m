From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] cryptopp: 8.2.0 -> 8.4.0
Date: Wed, 27 Jan 2021 13:18:16 +0000
Message-ID: <110795.c768279317@nixpkgs.nixlore.dev>
In-Reply-To: <110795@nixpkgs.nixlore.dev>
References: <110795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110795#issuecomment-768279317
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the [release notes](https://github.com/weidai11/cryptopp/releases), it looks like 8.4.0 actually reintroduces CVE-2019-14318.

Only 8.3.0 does have the fix, [but it seems to make things worse](https://github.com/weidai11/cryptopp/issues/994#issuecomment-752389621).

So I guess it'd make sense to revert this PR? It doesn't have a security benefit and it breaks packages.

See also my comment on the [original PR](https://github.com/NixOS/nixpkgs/pull/110555#issuecomment-768277887).
