From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `command-not-found` flake support
Date: Fri, 23 Sep 2022 15:46:06 +0000
Message-ID: <187894.c1256378330@nixpkgs.nixlore.dev>
In-Reply-To: <187894@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894#issuecomment-1256378330
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `command-not-found` is fundamentally incompatible with flakes since we can't add a generated `programs.sqlite` database like we did with channels.

Forgive my ignorance, but why not?

> In the future, perhaps `command-not-found` could query `search.nixos.org` to find a flake/package that provides a command.

A downside I see of having to query `search.nixos.org` is that we couldn't do it offline.
