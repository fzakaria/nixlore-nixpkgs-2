From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 13:30:36 +0000
Message-ID: <170550.c1111006152@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111006152
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should only install the `@prisma/client` library from npm, and the cli part from nix. The cli compiles a special version of the rust engines.

Your `prisma` binary should be in nix, e.g. `/run/current-system/sw/bin/prisma`.

And don't do `npx prisma` with nix, as our (Prisma) docs say.
