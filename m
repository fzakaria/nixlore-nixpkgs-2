From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cdparanoia: cleanup, fix build on powerpc
Date: Fri, 12 Feb 2021 00:03:45 +0000
Message-ID: <106413.c777877148@nixpkgs.nixlore.dev>
In-Reply-To: <106413@nixpkgs.nixlore.dev>
References: <106413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106413#issuecomment-777877148
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, done! And just to be sure, I also checked x86 -> aarch64, x86 -> powerpc, and powerpc -> x86 cross.

Amazing, thanks!

> Head commit was working but the merge commit was failing on borg aarch64 because the configure snippet was being appended as args to unset. This is now a mass rebuild, so I'll target staging (after the next automatic master -> staging merge, so I don't cause a mass notification).

Hmm, I don't quite understand. Why does it cause a mass rebuild now, but not before?
