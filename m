From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: disable line-clearing with TERM=dumb
Date: Fri, 01 Jul 2022 17:45:16 +0000
Message-ID: <179027.c1172577536@nixpkgs.nixlore.dev>
In-Reply-To: <179027@nixpkgs.nixlore.dev>
References: <179027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179027#issuecomment-1172577536
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if we do patch ninja we should do it in a form that can be upstreamed, looking at nix-specific environment variables doesn't sound like that would fit the case. maybe it's as simple as emitting line clearing only when outputting to a tty (which the builders do not)?
