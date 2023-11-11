From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sat, 11 Nov 2023 14:51:00 +0000
Message-ID: <245394.c1806836087@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1806836087
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased this branch on the current master and addressed most of @h7x4's feedback.
A full rebuild and all tests pass cleanly.

I also had to add overrides for two more packages, which got major releases in the meantime. And a fix for PostgreSQL >= 15 was also needed.

This PR has now gone **way beyond** its scope. I'm not willing to do any more changes, as otherwise this will stay open forever. Either it gets merged as-is or never.

I cannot justify wasting more time & energy, just to constantly keep up with the master branch.
