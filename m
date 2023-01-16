From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.httpie: re-enable tests
Date: Mon, 16 Jan 2023 12:24:10 +0000
Message-ID: <210996.c1383978563@nixpkgs.nixlore.dev>
In-Reply-To: <210996@nixpkgs.nixlore.dev>
References: <210996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210996#issuecomment-1383978563
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff Huh. Thanks! I did `nixpkgs-review rev` locally but that didn’t catch it—perhaps because at the point I based this on (https://github.com/NixOS/nixpkgs/commit/a4379d2b0deefedc8dba360897557707ea9ee9a7) a dependency of `httpie` (**EDIT:** `ephemeral-port-reserve`) did not build either? I’ll look into it.
