From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Sun, 12 Sep 2021 21:48:22 +0000
Message-ID: <131618.c917716349@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-917716349
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should definitely target staging. I know that staging cycles are slow but restarting the current one will just slow it down overall.

It was never about restarting the staging cycle. As I expressed in the staging matrix channel the intention was to have a staging cycle where this doesn't get bundled up with tons of stdenv, glibc, binutils, bash, ... changes that just make it painful to figure out why things a breaking.

I've rebased this onto staging now. I didn't test if this still works as I'm tired of rebuilding everything for days. Feel free to merge whenever you feel like it.
