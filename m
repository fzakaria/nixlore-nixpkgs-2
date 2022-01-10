From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.2.8 -> 3.2.9
Date: Mon, 10 Jan 2022 11:08:42 +0000
Message-ID: <154268.c1008767045@nixpkgs.nixlore.dev>
In-Reply-To: <154268@nixpkgs.nixlore.dev>
References: <154268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154268#issuecomment-1008767045
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failed builds does not seem to be influenced by the changes of this PR:

> ERROR: Could not find a version that satisfies the requirement asyncpg<0.25,>=0.20 (from mautrix-signal) (from versions: none)
> ERROR: No matching distribution found for asyncpg<0.25,>=0.20

> ERROR: Could not find a version that satisfies the requirement asyncpg<0.25,>=0.20 (from mautrix-facebook) (from versions: none)
> ERROR: No matching distribution found for asyncpg<0.25,>=0.20

Please consider the related PR #154135.
