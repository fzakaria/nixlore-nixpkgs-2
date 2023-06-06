From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: clean up usages of `cp -n`
Date: Tue, 06 Jun 2023 01:13:25 +0000
Message-ID: <236109.c1577752432@nixpkgs.nixlore.dev>
In-Reply-To: <236109@nixpkgs.nixlore.dev>
References: <236109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236109#issuecomment-1577752432
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yep, so it looks like it was building before the workaround: https://hydra.nixos.org/build/197920823, but it takes a crazy amount of time, so it timed out a lot.

I think we can just revert the workaround and mark it to build under `big-parallel`.
