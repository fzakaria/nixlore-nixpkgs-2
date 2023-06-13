From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Tue, 13 Jun 2023 17:09:37 +0000
Message-ID: <237544.c1589712178@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1589712178
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I did encounter the issue on the last update of postgres to 15.3 . It surprised me a bit to see my deployment failing because of that. That said, the service restarted and it was not a big deal. (That's why I made the PR in the first place. I'll be sure to wait longer on the next PR on gitea just to get more feedback).
All in all, it was an annoyance, but the system worked. I'm happy to take a screenshot next time this happens.
I am discussing for the interest of understanding the best solution, but I don't have any strong opinions here.
