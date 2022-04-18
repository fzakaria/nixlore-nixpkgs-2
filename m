From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nbd: fix nbd-server config section ordering
Date: Mon, 18 Apr 2022 16:17:40 +0000
Message-ID: <169176.r944567202@nixpkgs.nixlore.dev>
In-Reply-To: <169176@nixpkgs.nixlore.dev>
References: <169176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169176#pullrequestreview-944567202
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgtm, but saying that nbd-server *fails* is a bit harsh considering that the documentation explicitly states that `generic` must be the first section. might also make sense to disallow exports named `generic` though, because when those exist it *does* fail (the server seems to completely ignore the second `generic` section)
