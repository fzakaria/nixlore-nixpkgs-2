From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dulwich: Tests segfault on master
Date: Thu, 19 Nov 2020 20:25:52 +0000
Message-ID: <104275.c730617352@nixpkgs.nixlore.dev>
In-Reply-To: <104275@nixpkgs.nixlore.dev>
References: <104275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104275#issuecomment-730617352
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the wrong link. I blame hydra ui. But it is broken on master.

This is the same build from `master`: https://hydra.nixos.org/build/130780047

It is broken there and will be broken on nixos-unstable as soon as the channel gets bumped far enough, I guess.
I can reproduce the issue locally on the master branch.
