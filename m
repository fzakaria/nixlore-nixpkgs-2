From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: switch default from gcc10 to gcc11
Date: Sat, 10 Sep 2022 18:00:19 +0000
Message-ID: <174282.r1103161291@nixpkgs.nixlore.dev>
In-Reply-To: <174282@nixpkgs.nixlore.dev>
References: <174282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174282#pullrequestreview-1103161291
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested building nix and git with this change on top of 74a1793c659d09d7cf738005308b1f86c90cb59b for armv7l-linux, both native & cross.
The issue with boehm-gc is gone now.

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
