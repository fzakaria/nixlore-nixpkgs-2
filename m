From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Tue, 06 Dec 2022 20:52:17 +0000
Message-ID: <203997.c1339991486@nixpkgs.nixlore.dev>
In-Reply-To: <203997@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#issuecomment-1339991486
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually audited the whole list (and as such left out things that affected attrs that were not actually broken) and applied all suggestions from @SuperSandro2000 . Care to re-review?

Source code for the tool can be found here: https://github.com/Mindavi/nixpkgs-mark-broken/. It's still pretty rough, but hopefully gives some insights regardless.
