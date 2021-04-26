From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin_10_5: remove unmaintained version
Date: Mon, 26 Apr 2021 12:42:52 +0000
Message-ID: <120520.c826804238@nixpkgs.nixlore.dev>
In-Reply-To: <120520@nixpkgs.nixlore.dev>
References: <120520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120520#issuecomment-826804238
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It feels a bit weird to add it to the release notes, since it's going to be backported to 20.09

Then I would say we only backport the removal of the package, not the change of the module.
So you need to split the commit in two.
And for 21.05 (i.e. in master) we can get rid of the `stateVersion` thing but add a changelog entry.
