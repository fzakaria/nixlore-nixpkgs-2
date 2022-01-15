From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add Xyce at version 7.4
Date: Sat, 15 Jan 2022 09:39:40 +0000
Message-ID: <155086.c1013651969@nixpkgs.nixlore.dev>
In-Reply-To: <155086@nixpkgs.nixlore.dev>
References: <155086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155086#issuecomment-1013651969
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! :wave: Welcome to the NixOS community!

You need to work on the branch you're targeting, in this case `master`. As you've noticed, rebasing on `master` from a stable branch won't work, since they differ too much. Instead, cherry-pick your commits from the stable branch to `master`. Also, you can work on the `nixos-unstable` branch instead of stable if you want to avoid builds - then you can actually rebase on `master` when you're done.
