From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: fix nixos-rebuild
Date: Mon, 19 Jun 2023 18:02:17 +0000
Message-ID: <238618.c1597558075@nixpkgs.nixlore.dev>
In-Reply-To: <238618@nixpkgs.nixlore.dev>
References: <238618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238618#issuecomment-1597558075
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like we should back out that change for now instead. home-manager does seem to generate manpages, so they *do* need that patch. :(
