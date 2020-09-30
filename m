From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spidermonkey: remove spidermonkey_38 -> spidermonkey alias
Date: Wed, 30 Sep 2020 16:26:13 +0000
Message-ID: <99172.r499608694@nixpkgs.nixlore.dev>
In-Reply-To: <99172@nixpkgs.nixlore.dev>
References: <99172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99172#pullrequestreview-499608694
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

In my understanding, the aliases are there primarily for end-users, eg. if someone needs a JavaScript interpreter. There are more complete choices available (gjs or nodejs) so I doubt anybody uses it but the cost of keeping an alias in `aliases.nix` is low so we tend to create them these days.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
