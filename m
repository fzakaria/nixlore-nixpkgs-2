From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.4.2 -> 15.5.0
Date: Tue, 25 Oct 2022 02:04:07 +0000
Message-ID: <197470.c1289877311@nixpkgs.nixlore.dev>
In-Reply-To: <197470@nixpkgs.nixlore.dev>
References: <197470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197470#issuecomment-1289877311
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the `update-pg.patch` can be removed again since they have bumped that dependency to 1.4.3.

Correct -- guess I didn't notice the warning about it in my logs, somehow.

The `gitlab:assets:compile_webpack_if_needed` Rake action was changed to just `gitlab:assets:compile` this release, it seems.
