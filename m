From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metabase: 0.38.0 -> 0.41.4
Date: Sat, 11 Dec 2021 21:21:47 +0000
Message-ID: <150151.c991787736@nixpkgs.nixlore.dev>
In-Reply-To: <150151@nixpkgs.nixlore.dev>
References: <150151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150151#issuecomment-991787736
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could, albeit it's worth noting that Metabase releases seem to have about a year of support, which means that Metabase 0.38 released Feb 17, 2021 would have its support end before NixOS 21.11 support ends.

In a similar scenario, GitLab 14 was backported to stable (#128964), despite having a lot of potentially breaking changes: https://about.gitlab.com/releases/2021/06/22/gitlab-14-0-released/#release-removals (including one large one - dependency on non-default PostgreSQL version).

In this case, the breaking changes are pretty much just IE11 incompatibility.
