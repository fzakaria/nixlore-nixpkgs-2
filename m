From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Sat, 05 Feb 2022 06:10:05 +0000
Message-ID: <147639.c1030535784@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639#issuecomment-1030535784
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've tested locally and am running 249.8 on my machines without problem so far; I've already been recompiling systemd for an older bug might as well get both fixes.

The included patches applied without any change (not sure how to test musl patches though), here's the rebased version with these 2 patches + systemd bump, even if that's the easy part:
https://github.com/martinetd/nixpkgs/tree/systemd-249-8
