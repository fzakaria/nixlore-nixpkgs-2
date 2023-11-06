From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Mon, 06 Nov 2023 10:39:27 +0000
Message-ID: <228346.c1794531330@nixpkgs.nixlore.dev>
In-Reply-To: <228346@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#issuecomment-1794531330
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that netboot tests are broken, it's that `directBoot` is broken, as you'll see if you try to run the `directBoot` test from this PR without the first commit.  The NixOS netboto tests don't use `directBoot`, so they're still working.
