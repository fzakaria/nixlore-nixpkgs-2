From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Wed, 09 Mar 2022 02:43:41 +0000
Message-ID: <160972.c1062499307@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1062499307
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Edit: Not quite sure if we should also propagate `dbusSupport` through via `sway-unwrapped.override { inherit isNixOS enableXWayland; };` but we could always re-visit that later if necessary/useful and it should be good to go for now.

I'm not yet using NixOS (just nixpkgs) so I at the moment I can't test that properly.

> Another nit would be `trayEnabled ? systemdSupport && dbusSupport`.)

Implemented in PR #163402
