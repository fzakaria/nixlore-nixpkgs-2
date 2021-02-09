From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cdparanoia: cleanup, fix build on powerpc
Date: Tue, 09 Feb 2021 20:43:28 +0000
Message-ID: <106413.c776230389@nixpkgs.nixlore.dev>
In-Reply-To: <106413@nixpkgs.nixlore.dev>
References: <106413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106413#issuecomment-776230389
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Head commit was working but the merge commit was failing~~ (edit: not so sure about this, might have just gotten my git branches confused) on borg aarch64 because the configure snippet was being appended as args to `unset`. This is now a mass rebuild, so I'll target staging (after the next automatic master -> staging merge, so I don't cause a mass notification).
