From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: fixes for prefixed pkg-config
Date: Mon, 20 Jun 2022 18:53:06 +0000
Message-ID: <176952.c1160752424@nixpkgs.nixlore.dev>
In-Reply-To: <176952@nixpkgs.nixlore.dev>
References: <176952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176952#issuecomment-1160752424
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the one hand I do agree that it'll give a lot of headaches for leaf packages, on the other hand it does help ensuring that packages will do more _correct_ packaging.

I'll probably drop the commit though and think if we can do this in another way. I'm not 100% sure how we can enforce this better. Maybe we can enforce it when strictDeps is set? It does kinda make sense to me that we then introduce additional 'strictness' improvements. How does that sound?
