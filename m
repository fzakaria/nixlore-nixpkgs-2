From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: 1.5.3 -> 1.5.5
Date: Fri, 06 Oct 2023 08:23:15 +0000
Message-ID: <258809.rc1348403176@nixpkgs.nixlore.dev>
In-Reply-To: <258809.rc1348400156@nixpkgs.nixlore.dev>
References: <258809@nixpkgs.nixlore.dev> <258809.rc1348400156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258809#discussion_r1348403176
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vencord/package-lock.json b/pkgs/misc/vencord/package-lock.json

While the dependencies haven't changed between 1.5.4 and 1.5.5, this lockfile should still match the version we are packaging, to avoid confusing people who didn't read all the comments on this PR.
