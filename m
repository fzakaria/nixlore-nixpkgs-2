From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Mon, 31 Jul 2023 17:18:59 +0000
Message-ID: <243777.c1658817963@nixpkgs.nixlore.dev>
In-Reply-To: <243777@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#issuecomment-1658817963
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just removing the line won't work, we need to replace it with a lower version (or an unversioned specification).

You are right, I forgot it was a find_package not a check, but same idea, if that works for you I can try to do it (and see how can I make it fail if not substitution happens).
