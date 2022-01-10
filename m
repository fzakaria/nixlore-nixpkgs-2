From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.34.2 -> 0.34.3
Date: Mon, 10 Jan 2022 18:30:45 +0000
Message-ID: <154309.c1009216544@nixpkgs.nixlore.dev>
In-Reply-To: <154309@nixpkgs.nixlore.dev>
References: <154309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154309#issuecomment-1009216544
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So can we revert until the version where tests don't fail, instead of bumping to yet another version?

It's just that even the tests of 0.34.2 and 0.34.1 fail. I suspect this is due to a dependency of notmuch that got upgraded and it's API slightly changed in a way that failed the tests, but hopefully not notmuch itself. Unfortunately, I don't have the resources and/or the time to bisect this and this issue is blocking neomutt users from upgrading their systems.
