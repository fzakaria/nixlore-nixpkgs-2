From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop Qt5 < 5.15
Date: Sat, 03 Dec 2022 09:01:14 +0000
Message-ID: <202661.c1336117952@nixpkgs.nixlore.dev>
In-Reply-To: <202661@nixpkgs.nixlore.dev>
References: <202661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202661#issuecomment-1336117952
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was caused by a mistake in another PR (https://github.com/NixOS/nixpkgs/pull/202465#issuecomment-1336114733) but should have waited for CI to finish after the force-push as it would have shown that merging this would break eval.

https://github.com/NixOS/nixpkgs/pull/204250
