From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: use supported JRE
Date: Wed, 31 May 2023 00:43:58 +0000
Message-ID: <235015.c1569328273@nixpkgs.nixlore.dev>
In-Reply-To: <235015@nixpkgs.nixlore.dev>
References: <235015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235015#issuecomment-1569328273
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @raboof,

Have you seen [1]?  The current version of Squirrel, the Java parts at least, do actually support Java 19 (as announced in the release notes[2])...however the launcher scripts are out of date and as far as I can tell just need to have newer version numbers added to a version check.  I mean to add a patch for this, but it fell off my radar, so thanks for the reminder.  Do you mind if we continue with this approach instead?  I think it would be preferable to forcing users to have an older, extra JVM on their systems.  I've created a PR for this fix: https://github.com/NixOS/nixpkgs/pull/235096

Thanks!

[1] https://github.com/NixOS/nixpkgs/pull/209299#pullrequestreview-1246995881
[2] http://www.squirrelsql.org/#latestnews
