From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpm: remove ncurses null override
Date: Sun, 31 Jul 2022 06:43:20 +0000
Message-ID: <183810.c1200360855@nixpkgs.nixlore.dev>
In-Reply-To: <183810@nixpkgs.nixlore.dev>
References: <183810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183810#issuecomment-1200360855
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's because `w3m` uses `gpm-ncurses = gpm.override { inherit ncurses; };` and `gpm` now uses `withNcurses = false;`.
