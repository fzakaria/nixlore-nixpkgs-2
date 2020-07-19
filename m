From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdesu: provide a script in bin and look for daemon first in /run/wrappers/bin
Date: Sun, 19 Jul 2020 19:04:11 +0000
Message-ID: <93306.rc456943250@nixpkgs.nixlore.dev>
In-Reply-To: <93306.patch.7deb1c703291@nixpkgs.nixlore.dev>
References: <93306@nixpkgs.nixlore.dev> <93306.patch.7deb1c703291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93306#discussion_r456943250
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kdesu-search-for-wrapped-daemon-first.patch b/pkgs/development/libraries/kde-frameworks/kdesu-search-for-wrapped-daemon-first.patch
> @@ -0,0 +1,38 @@
> +From 01af4d2a098e5819c09bca37568941dcd4b89d0b Mon Sep 17 00:00:00 2001

Please create a directory for `kdesu` in `kde-frameworks` and move this patch there.
