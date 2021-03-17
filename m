From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Wed, 17 Mar 2021 00:08:18 +0000
Message-ID: <116074.r613821717@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#pullrequestreview-613821717
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Awesome work @talyz... as always!

A few points I'll bring up, take them or leave them:
- Personally I prefer to use the [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) suggested route of `settings` over `extraConfig`, even the way you have implemented it. Suggested change [here](https://github.com/NixOS/nixpkgs/commit/6fbc6aba3891b76ae750537097545ff35d068aea).
- Inbound e-mail should be **super** simple to setup with `postfix` - no mucking around with POP because it looks like `discourse` exposes an api endpoint you could just throw inbound e-mail at via curl. Might be worth a mention in the docs, or a future PR :man_shrugging: I only mention because e-mail seems popular on our NixOS discourse.

Again, awesome work, good to go in my opinion. Any additional changes are gravy on top :+1:

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
