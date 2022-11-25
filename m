From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.11] nixos/tests/mastodon: update test
Date: Fri, 25 Nov 2022 14:38:17 +0000
Message-ID: <202857.c1327569607@nixpkgs.nixlore.dev>
In-Reply-To: <202857@nixpkgs.nixlore.dev>
References: <202857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202857#issuecomment-1327569607
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry. Then we're blocked on the backport of https://github.com/NixOS/nixpkgs/pull/117126.

I'm not sure it's ok to backport it though. It does change the behaviour and requires user intervention in some cases. I think those are the kind of changes that one wants to read in the release notes before having them on ones machine.
