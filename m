From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: init moosefs module and test
Date: Thu, 03 Feb 2022 03:25:35 +0000
Message-ID: <140891.r871331115@nixpkgs.nixlore.dev>
In-Reply-To: <140891@nixpkgs.nixlore.dev>
References: <140891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140891#pullrequestreview-871331115
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not familiar with this software but everything about the module and test LGTM 👍

A few nitpicks, if you're interested:
- all option `description` values should end in a period
- `users.extraUsers` and `users.extraGroups` have been renamed to `users.users` and `users.groups`

Final question: does it make sense to have an `openFirewall` option?

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
