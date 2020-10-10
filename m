From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 20:09:25 +0000
Message-ID: <100066.c706604693@nixpkgs.nixlore.dev>
In-Reply-To: <100066@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#issuecomment-706604693
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and 1 more thing: I'm rather sure this change shouldn't trigger rebuilds - ofborg detects it [this way](https://github.com/NixOS/ofborg#running-meta-checks-locally) and in the "eval" check of the PR, there's a link to the list of changed outputs. Also the PR's labels ofborg sets reflects that.
