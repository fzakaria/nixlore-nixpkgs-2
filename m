From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailman-web-unstable: 2019-09-29 -> 2021-04-10
Date: Wed, 14 Apr 2021 12:48:01 +0000
Message-ID: <119135.c819491176@nixpkgs.nixlore.dev>
In-Reply-To: <119135@nixpkgs.nixlore.dev>
References: <119135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119135#issuecomment-819491176
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR changed the path mailman-web uses for its database, which broke the mailman module. @m1cr0man, did you test this PR with the Mailman NixOS module? I've reverted this PR in [d0ead90](https://github.com/NixOS/nixpkgs/commit/d0ead9021e93bbf162c7625627d426ea4206b9a4) and marked mailman-web as broken, since it's better to have somebody be unable to update than to update their system into something that's broken at runtime that they might not even notice.

Yes! Infact it was due to a database migration I was doing myself that necessitated the update.

What is the actual issue with the path here? It is working just fine on my system, although both my core and hyperkitty are set to use postgres not sqlite.

I would rather fix the issue than mark it as broken. The package was over a year out of date on nixos.
