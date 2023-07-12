From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "irrd: init at 4.2.6"
Date: Wed, 12 Jul 2023 12:23:41 +0000
Message-ID: <242957.c1632434266@nixpkgs.nixlore.dev>
In-Reply-To: <242957@nixpkgs.nixlore.dev>
References: <242957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242957#issuecomment-1632434266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The poetry2nix implementation of the packaging reflects this upstream wish to fully determine the dependencies they are running with.

We can't satisfy this in nixpkgs like any other distro can't.

> Maybe make this a "**poetry2nix is not allowed inside nixpkgs**", since the current phrasing could be interpreted as "any of the listed tools can be used".

I am currently working on clarification for that.
