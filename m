From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Fix when running without aliases
Date: Mon, 09 Nov 2020 14:21:43 +0000
Message-ID: <103196.r526302304@nixpkgs.nixlore.dev>
In-Reply-To: <103196@nixpkgs.nixlore.dev>
References: <103196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103196#pullrequestreview-526302304
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There are too many `with expr;` in that file (see [this](https://nix.dev/anti-patterns/language.html#with-attrset-expression)), but at least this doesn't make things worse.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
