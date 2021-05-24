From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.3 -> 21.1.1
Date: Mon, 24 May 2021 19:15:42 +0000
Message-ID: <119558.c847273812@nixpkgs.nixlore.dev>
In-Reply-To: <119558@nixpkgs.nixlore.dev>
References: <119558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119558#issuecomment-847273812
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This still can't be merged as-is (to staging-next) due to containing extra commits from staging.

Oh boy, I really messed that one up... :o First I forgot to specify `staging-next` when rebasing (and my remote tracking / ustream branch was `staging`) and when I noticed this I accidentally re-pushed to `primeos:staging-next` instead of `primeos:mesa-next` (which I didn't realize and explains why the extra commits where still in there). Seems like I was lacking some attention...

Anyway, sorry about that, it's fixed now.
@ofborg test sway
