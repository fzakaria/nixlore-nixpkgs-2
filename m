From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC 140 migration plan
Date: Wed, 13 Dec 2023 22:39:10 +0000
Message-ID: <258650.c1854807793@nixpkgs.nixlore.dev>
In-Reply-To: <258650@nixpkgs.nixlore.dev>
References: <258650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258650#issuecomment-1854807793
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Maybe there's a way to reconcile the concerns about breaking update scripts. A regex fishing for `../..` patterns could with some probablility identify update scripts that break out of their unit folder-boundary and would thus likely break after migration. These could then be put in another shortlist and scheduled for manual migration. Would that be a viable way out for keeping the gameplan and reasonably addressing @SuperSandro2000 's concerns?
