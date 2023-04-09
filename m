From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: Fix invalid hash for aarch64-linux package
Date: Sun, 09 Apr 2023 16:57:37 +0000
Message-ID: <225433.c1501169850@nixpkgs.nixlore.dev>
In-Reply-To: <225433@nixpkgs.nixlore.dev>
References: <225433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225433#issuecomment-1501169850
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please target master branch. After that lands we'll backport to release-22.11.

master-branch already has newer version 1.1.3 of the firecracker, and in that the aarch64-linux package works.

This PR was just to patch the older version 1.1.2 of nixos-22.11 to make it working.

Or do you mean I should just change the PR to point into master and then you do some magic to create a backport PR?

> Why don't we just backport 1.1.3 instead?
~~Backporting 1.1.3 to 22.11 would be fine to me, but how to request/trigger that? There is even the old PR
https://github.com/NixOS/nixpkgs/pull/202979~~ Ah good you did that already
