From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: 5.1.59 -> 8.0.31
Date: Sat, 03 Dec 2022 19:47:43 +0000
Message-ID: <203662.c1336246244@nixpkgs.nixlore.dev>
In-Reply-To: <203662@nixpkgs.nixlore.dev>
References: <203662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203662#issuecomment-1336246244
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we can probably just skip the backport in stable.

> If we intend to go for the backport we need to test as many apps as possible, because regressions in apps like keycloak, jira, confluence will be highly problematic.

I might be missing something but it does not look like too many apps are affected. I'm guessing most of them retrieve it via their package manager?
Still there is at least Bamboo and Confluence which are quite big where it is not easy to do thorough checks.

> Maybe we could also think about replacing this with https://mariadb.com/kb/en/about-mariadb-connector-j/

No personal opinion on this, I have no real skin in the Java game.
