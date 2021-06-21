From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] Revert "php/generic: Allow to extend PHP_INI_SCAN_DIR"
Date: Mon, 21 Jun 2021 14:46:06 +0000
Message-ID: <127679.r688512475@nixpkgs.nixlore.dev>
In-Reply-To: <127679@nixpkgs.nixlore.dev>
References: <127679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127679#pullrequestreview-688512475
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/NixOS/nixpkgs/pull/127678 and using `--prefix-dedup` looks like a more permanent fix, but it needs testing and needs to go through staging, so for now, I'd say reverting is the way to go. Especially on stable, since this broke at least tt-rss.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
