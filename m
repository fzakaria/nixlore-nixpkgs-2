From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Remove `SNAP_NAME=firefox` in wrapper
Date: Mon, 19 Apr 2021 08:17:46 +0000
Message-ID: <119849.c822272063@nixpkgs.nixlore.dev>
In-Reply-To: <119849@nixpkgs.nixlore.dev>
References: <119849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119849#issuecomment-822272063
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct branch for backports is `release-20.09`.

> It appears that unstable already has this change, but it causes real pain for me on nixos-20.09.

I think you should try to find the commit on unstable that fixed it and `git cherry-pick` it instead.
