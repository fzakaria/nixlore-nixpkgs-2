From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wownero: 0.8.0.1 -> 0.9.2.2
Date: Sun, 11 Apr 2021 23:54:42 +0000
Message-ID: <117868.c817395729@nixpkgs.nixlore.dev>
In-Reply-To: <117868@nixpkgs.nixlore.dev>
References: <117868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117868#issuecomment-817395729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this package can't be updated it should be dropped.

It can but the outdated vendored sources should be removed to not accidentally link against them.

If @fuwa25519 would have found the gitea download link right away we could have saved this entire discussion. Unvendoring is often a task when packaging a program for a distribution or at least removing outdated vendored sources especially if they are already contained in the distro.
