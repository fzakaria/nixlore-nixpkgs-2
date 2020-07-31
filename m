From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ftfy: 5.7 -> 5.8
Date: Fri, 31 Jul 2020 06:48:15 +0000
Message-ID: <94195.r458951118@nixpkgs.nixlore.dev>
In-Reply-To: <94195@nixpkgs.nixlore.dev>
References: <94195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94195#pullrequestreview-458951118
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 94195` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- python38Packages.wordfreq

  3 package built:
- python37Packages.ftfy
  - python37Packages.wordfreq
  - python38Packages.ftfy

`python38Packages.wordfreq` was already failing. Tested ftfy with some mojibake. Works.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
