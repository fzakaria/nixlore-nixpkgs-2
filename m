From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: fork from nixos/gitea (split)
Date: Thu, 21 Sep 2023 00:31:49 +0000
Message-ID: <248310.c1728593482@nixpkgs.nixlore.dev>
In-Reply-To: <248310@nixpkgs.nixlore.dev>
References: <248310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248310#issuecomment-1728593482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Migrating an existing forgejo instance using nixos/gitea needs to be done manually. Mainly, moving `/var/lib/gitea` to `/var/lib/forgejo` and, in case of PSQL/MySQL either renaming the database or changing the `cfg.database.name` option to `"gitea"`.
> 
> But it has yet to be decided where to put detailed migration instructions.

I don't understand why this was done. This makes migrating from gitea to forgejo unnecessarily hard for no technically reason. I could still just change services.gitea.package to forgejo and it would probably just work out of the box.

> In the future, nixos/forgejo and nixos/gitea will further diverge.

This is what we are being told for almost a year now but I don't see it coming. The promised features like federation are still not available and forgejo is right now mostly a reskin of gitea with some detail changes.

What I am trying to express is that I am rather disappointed with the current situation.
