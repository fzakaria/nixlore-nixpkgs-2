From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Tue, 22 Jun 2021 04:42:30 +0000
Message-ID: <127736.c865534132@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-865534132
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next:
I'm trying to separate oil into an interactive version and a non-interactive one. (including readline or not, since it seems readline is used for interactivity).
I'm adding ncurses6 to the list of allowed requisites of stdenv  stage3 since oil depends on it.
