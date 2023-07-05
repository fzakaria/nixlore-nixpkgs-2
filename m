From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odig: Init at 0.0.9
Date: Wed, 05 Jul 2023 13:13:56 +0000
Message-ID: <241493.c1621734166@nixpkgs.nixlore.dev>
In-Reply-To: <241493@nixpkgs.nixlore.dev>
References: <241493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241493#issuecomment-1621734166
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's slightly cleaner but not a huge win

Sorry to insist but I believe this is a huge win. The popularity of the other `build*Package` shows that such an abstraction is necessary.

It's reducing the length of a package definition by 1/3 and abstract away 6 concepts that are unrelated to the package and will evolve independently (topkg's deps, topkg's build rules, package naming, minimum ocaml version, `strictDeps`, `meta.platforms`).
