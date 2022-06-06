From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Mon, 06 Jun 2022 13:35:04 +0000
Message-ID: <173613.c1147454867@nixpkgs.nixlore.dev>
In-Reply-To: <173613@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#issuecomment-1147454867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `tools/games` an appropriate path for Butler?

Normally that path is for games but game related tools might also fit in there. Otherwise applications/misc or tools/misc.

>  Should it maybe be in the same folder as Itch?

If it is a very direct dependency of itch and has no use outside of itch this would be probably be the better option.
