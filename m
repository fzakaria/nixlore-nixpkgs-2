From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gnome3: enable debug mode
Date: Tue, 14 Jul 2020 02:47:49 +0000
Message-ID: <93089.r447746951@nixpkgs.nixlore.dev>
In-Reply-To: <93089@nixpkgs.nixlore.dev>
References: <93089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93089#pullrequestreview-447746951
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If this helps debug test failures, I'm greatly in favor of this (at least until we figure out why they can be so flaky).

These tests failing is annoying because: 1) I can never reproduce them locally (even by checking out the same revision and/or using Hydra's "reproduce failure" script); and 2) it appears to be one flaky test ("Open Gnome Terminal"; see: https://hydra.nixos.org/build/123782525) that ends up blocking the entire nixos-unstable channel (at the very least).

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
