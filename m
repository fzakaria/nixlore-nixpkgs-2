From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.fonttools: avoid deprecation warnings from fontTools.misc.py23
Date: Tue, 21 Dec 2021 12:57:09 +0000
Message-ID: <151415.c998757108@nixpkgs.nixlore.dev>
In-Reply-To: <151415@nixpkgs.nixlore.dev>
References: <151415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151415#issuecomment-998757108
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not patch out the DeprecationWarnings as they are indeed correct and working as intended. The only problem is that the internal import causes the Sage tests to fail, so the question is which workaround is better for now.

Hopefully we can update fonttools soon, but this is blocked on finishing their new release.
