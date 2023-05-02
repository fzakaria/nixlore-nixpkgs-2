From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: 3.24 -> 3.25, fix build broken by GLib update
Date: Tue, 02 May 2023 16:43:23 +0000
Message-ID: <229123.c1531803486@nixpkgs.nixlore.dev>
In-Reply-To: <229123@nixpkgs.nixlore.dev>
References: <229123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229123#issuecomment-1531803486
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nbd released a new version yesterday.  According to a statement in the [git tag on github](https://github.com/NetworkBlockDevice/nbd/releases/tag/nbd-3.25), they are now moving to github with their releases.  So I replaced the my previous branch that fixed the issue with two patches with a branch that simply updates to the new version.  Also rebased onto current `nixos-unstable` and tested again (VM tests as well as the netboot scenario described in the PR text above) -- all OK.
