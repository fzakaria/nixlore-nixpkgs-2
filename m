From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/servers: switch to fetchFromGitHub
Date: Mon, 20 Sep 2021 12:26:39 +0000
Message-ID: <138526.c922882365@nixpkgs.nixlore.dev>
In-Reply-To: <138526@nixpkgs.nixlore.dev>
References: <138526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138526#issuecomment-922882365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One possible reason for the patch apply failure is that a previous version bump didn't update the hash so it was still pulling the old source from the cache.

This is exactly what happened https://github.com/Stunkymonkey/nixpkgs/commit/0356c1b87d2d523bfd69b59cfc129dda77c77bec#diff-e68f5d809d2fa238184225663fa070248a2d805c320ddeab932e4e7c45b9c33fR17

Since no one noticed it since over 2 years and the project seems to be dead anyway I would suggest to mark it broken and let someone interested in the project deal with it.
