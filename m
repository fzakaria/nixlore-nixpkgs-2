From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [staging] openldap: remove deprecated options, improve encapsulation
Date: Mon, 13 Jun 2022 13:32:47 +0000
Message-ID: <176449.c1153920749@nixpkgs.nixlore.dev>
In-Reply-To: <176449@nixpkgs.nixlore.dev>
References: <176449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176449#issuecomment-1153920749
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just landed #177084, which does the equivalent of https://github.com/NixOS/nixpkgs/commit/510650a40b6fbc66ee98fa4a6ace398745da697a ; this should be one fewer change to cherry-pick out :) (sorry I don't have much time for reviewing PRs right now, I learned of yours after making #177084 and decided to land as it was ready while yours seems much bigger and to still need some work at least from the review point of view)

Overall my suggestion for getting that PR landed would be, if your commits are more or less independent you should probably try to split it up into multiple small PRs, that has a better chance of getting it under the "I have 5 minutes to perform a review while $stuff is compiling at work" bar that gets PRs reviewed faster :)
