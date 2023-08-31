From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pkutils: replace nose with nose3
Date: Thu, 31 Aug 2023 02:39:49 +0000
Message-ID: <252364.c1700288575@nixpkgs.nixlore.dev>
In-Reply-To: <252364@nixpkgs.nixlore.dev>
References: <252364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252364#issuecomment-1700288575
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe pygogo needs a similar fix.

Yes, thanks for noticing. I've been thinking about this and feel that:

1. It's a good idea to send PRs upstream to migrate from `nose` to `nose3` and pull those patches or updates in.
2. For Python 3.11 update in a timely way, I want to explore patching our packaged version of `nose` to continue working.
