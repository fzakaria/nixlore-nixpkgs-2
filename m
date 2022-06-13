From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] python310Packages.pyjwt: fix CVE-2022-29217
Date: Mon, 13 Jun 2022 01:12:33 +0000
Message-ID: <177351.c1153352340@nixpkgs.nixlore.dev>
In-Reply-To: <177351@nixpkgs.nixlore.dev>
References: <177351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177351#issuecomment-1153352340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even after changing `hash` to `sha256`, the patch from [jpadilla/pyjwt@9c52867](https://github.com/jpadilla/pyjwt/commit/9c528670c455b8d948aff95ed50e22940d1ad3fc) doesn't apply cleanly in `jwt/algorithms.py`. Any suggestions what to do?

Since 21.11 is only supported until the end of the month, https://github.com/NixOS/nixpkgs/pull/177451 might be an appropriate "solution".
