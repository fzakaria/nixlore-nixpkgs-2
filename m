From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma: #135934 follow-up corrections
Date: Sat, 25 Sep 2021 11:09:48 +0000
Message-ID: <139298.c927105593@nixpkgs.nixlore.dev>
In-Reply-To: <139298@nixpkgs.nixlore.dev>
References: <139298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139298#issuecomment-927105593
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada sure thing. Also, what I'm thinking about as a next step is to somehow get the `prisma` package out from the autoupdates, because every time you update `prisma` you must set the `prisma-engines` to the same version.

So this needs more work, but for now it should give you a working `prisma` binary and you can do a `shell.nix`, setting the env vars to the `prisma-engines` install location to get a working dev env.
