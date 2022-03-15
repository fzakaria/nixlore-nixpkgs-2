From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-tour: refactor, add desktop entry, 0.0.1 -> unstable-2022-01-03
Date: Tue, 15 Mar 2022 18:12:24 +0000
Message-ID: <163575.c1068303753@nixpkgs.nixlore.dev>
In-Reply-To: <163575@nixpkgs.nixlore.dev>
References: <163575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163575#issuecomment-1068303753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 done. btw what's the reason for not using pname in `installPhase` and `desktopItems`?

Its easier to overlook if not every occurrence of pname is substituted.
