From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 13:53:12 +0000
Message-ID: <170550.c1111031858@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111031858
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a test with my example repo (in here: https://github.com/pimeys/nix-prisma-example/):

First I `nix flake update`, and get the latest prisma from main (3.12.0). I also updated the `package.json` to use the client version 3.12.0.

I can `prisma generate`, `prisma db push` and I can `npx ts-node index.ts` successfully...
