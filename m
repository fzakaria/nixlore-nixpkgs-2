From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: add darwin support
Date: Fri, 14 Jul 2023 22:00:31 +0000
Message-ID: <243510.r1531097812@nixpkgs.nixlore.dev>
In-Reply-To: <243510@nixpkgs.nixlore.dev>
References: <243510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243510#pullrequestreview-1531097812
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM minor some minor comments.

Can you also add:
```
__darwinAllowLocalNetworking = true;
```
to the derivation so that the tests pass when the Darwin sandbox is enabled?
