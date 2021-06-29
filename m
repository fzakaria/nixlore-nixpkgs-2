From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ceph: test bluestore and ceph-volume
Date: Tue, 29 Jun 2021 22:11:26 +0000
Message-ID: <107822.c870953185@nixpkgs.nixlore.dev>
In-Reply-To: <107822@nixpkgs.nixlore.dev>
References: <107822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107822#issuecomment-870953185
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since bfc11c643d9e0bd2d79c5de86d0bddce589b56d0 added bluestore tests, I'm not sure how useful this MR is any more.

This does use `ceph-volume` but it doesn't seem optimal since it has to be run with `--no-systemd` to avoid it trying to edit systemd files, which on NixOS are managed by Nix...

Is it worth trying to update this, or should I just close it? I've been a bit low on time, but should have some time next week when I might be able to revisit it.
