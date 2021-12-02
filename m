From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: relax dependencies
Date: Thu, 02 Dec 2021 04:03:56 +0000
Message-ID: <147483.c984272554@nixpkgs.nixlore.dev>
In-Reply-To: <147483@nixpkgs.nixlore.dev>
References: <147483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147483#issuecomment-984272554
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, the async_timeout fallout radius is too big and I think it shouldn't have landed before the branch-off.

Sorry for that.

I don't think reverting https://github.com/NixOS/nixpkgs/pull/145602 is an option either, so I suggest we mark `home-assistant` as broken. It would be nice if we could make the error message refer people to the wiki.
