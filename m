From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Sun, 27 Nov 2022 12:10:29 +0000
Message-ID: <200724.c1328233338@nixpkgs.nixlore.dev>
In-Reply-To: <200724@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#issuecomment-1328233338
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Then change the defaults to `null`, or perhaps add a new option so the defaults can be `if config.services.postgresql.declarativeRoleClauses then false else null`?

I don't know. This might be a bit out of place if we don't make the other things more declarative. Can be done in a follow up PR if desired.

The PR contains many commits, which should be squashed. I doesn't look like there's an intermediate change that would warrant having more than one commit. @JonathanLorimer could you squash them?
