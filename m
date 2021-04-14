From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailman-web-unstable: 2019-09-29 -> 2021-04-10
Date: Wed, 14 Apr 2021 12:23:31 +0000
Message-ID: <119135.c819476545@nixpkgs.nixlore.dev>
In-Reply-To: <119135@nixpkgs.nixlore.dev>
References: <119135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119135#issuecomment-819476545
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR changed the path mailman-web uses for its database, which broke
the mailman module.  @m1cr0man, did you test this PR with the Mailman
NixOS module?

I've reverted this PR in d0ead9021e93bbf162c7625627d426ea4206b9a4 and
marked mailman-web as broken, since it's better to have somebody be
unable to update than to update their system into something that's
broken at runtime that they might not even notice.
