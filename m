From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set PHP_INI_SCAN_DIR only when not provided
Date: Fri, 11 Feb 2022 15:45:41 +0000
Message-ID: <157287.c1036348956@nixpkgs.nixlore.dev>
In-Reply-To: <157287@nixpkgs.nixlore.dev>
References: <157287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157287#issuecomment-1036348956
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behavior of `--prefix` has now been fixed to not produce duplicates, so I was going to suggest reverting #127677, but I guess that won't solve this problem, only #109383 again. Unless we come up with a solution that works for both, I guess we'll have to decide which is most important.
