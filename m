From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Fri, 14 Jul 2023 21:30:17 +0000
Message-ID: <243533.c1636465338@nixpkgs.nixlore.dev>
In-Reply-To: <243533@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#issuecomment-1636465338
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If youre applying a patch to every ide, its probably a better idea to put it in `linux.nix` and/or `darwin.nix`.

(from the blogpost)

> ...or because [`REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS`] was 0 and at the end of the launch script it would still be set and used by the IDE later down the line.

why is this a problem?
