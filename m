From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: replace --no-clobber with --update=none
Date: Wed, 16 Aug 2023 13:25:06 +0000
Message-ID: <248735.c1680602292@nixpkgs.nixlore.dev>
In-Reply-To: <248735@nixpkgs.nixlore.dev>
References: <248735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248735#issuecomment-1680602292
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change lgtm. Could you add a regression test for it in `nixos/tests/docker-tools.nix`?

It seems that we currently already have a regression relating to fakeroot / fakechroot. Could use some help with that. Otherwise we might have to disable that.
