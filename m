From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Fri, 18 Feb 2022 08:26:42 +0000
Message-ID: <156798.c1044131362@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#issuecomment-1044131362
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucc AFAIK this doesn't have a fix for https://github.com/NixOS/nixpkgs/issues/159623, which is a regression from https://github.com/NixOS/nixpkgs/commit/ce8c102a468a795fca428d2e9576652ad8d13e59. Reverting that change should fix the error reporting, revealing the underlying error (in my case it was ENOSPACE, indicating my boot partition was full). Since this branch hasn't been rebased since that was merged, there would be a merge conflict i guess.
