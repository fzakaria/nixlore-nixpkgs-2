From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Tue, 30 Nov 2021 01:49:57 +0000
Message-ID: <147639.c982203795@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639#issuecomment-982203795
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd: Just opened a backport pull request in systemd/systemd-stable#148 in the hopes that they accept the backport. If it doesn't work out we can still apply the commits downstream.

Addendum: Since I wasn't sure whether you tested https://github.com/systemd/systemd/pull/21320 specifically or just systemd `main`, I specifically tested the backport pull request for the test added here and it succeeds.
