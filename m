From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Wed, 29 Sep 2021 12:40:04 +0000
Message-ID: <139755.c930137180@nixpkgs.nixlore.dev>
In-Reply-To: <139755@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#issuecomment-930137180
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you consider using the version `2.04` of `ledit`? This could avoid all the trouble related to `camlp5-8`.

Nope, this would have made the change easier, but I didn't think about it.
Should I do this instead of upgrading `ocamlp5` ? It would kill two birds with one stone, but if it's problematic I can revert it and just do what you suggested
