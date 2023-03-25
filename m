From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.mkfontscale: 1.2.1 -> 1.2.2
Date: Sat, 25 Mar 2023 20:07:28 +0000
Message-ID: <223049.c1483911578@nixpkgs.nixlore.dev>
In-Reply-To: <223049@nixpkgs.nixlore.dev>
References: <223049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223049#issuecomment-1483911578
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Converting to draft to explore `paperwork` failure. Looks like a regression.

Ah, fails on vanilla `master` when used with `--rebuild`. Not a regression, but an obscure impurity (or flakiness).
