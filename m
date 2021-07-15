From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.13.93 -> 2.13.94
Date: Thu, 15 Jul 2021 17:42:37 +0000
Message-ID: <129675.c880890592@nixpkgs.nixlore.dev>
In-Reply-To: <129675@nixpkgs.nixlore.dev>
References: <129675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129675#issuecomment-880890592
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to fast-pace a mass-rebuild-inducing change like this in order to unbreak what's currently broken on `master` and on the following three channels?
- ` nixpkgs-unstable`
- ` nixos-unstable-small`
- ` nixos-unstable`

I guess most affected applications _can_ be used despite the current broken font rendering behavior, but it sure isn't a pleasant experience. (Speaking as someone affected by #129733) Sure, one can work around this by running the application from a not-affected nixpkgs-revision despite the system being on an affected revision, or one can reset one's whole system to such a revision (or to some not affected channel), but I don't think users should be expected to have to do that any longer than the shortest periods of time.
