From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sile:_0.10.12_=E2=86=92_0.10.13?=
Date: Thu, 28 Jan 2021 17:42:37 +0000
Message-ID: <105438.c769257179@nixpkgs.nixlore.dev>
In-Reply-To: <105438@nixpkgs.nixlore.dev>
References: <105438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105438#issuecomment-769257179
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be it's needed for the tests?

Yes, that's possible.

> The fact that we need autoconf & automake (for whatever rightful or not reasons), it's not the reason it was broken on Darwin.

I'd like to get to the bottom of this and eliminate whatever reasons there may be.

Lets say I had a working Docker or VirtualBox image spun up with Nix on board (I have both). What would be the most expeditious way to play with this formula such that I can edit it to experiment without waiting for CI and such that I can feed it test tarballs of unreleased sources. For science.
