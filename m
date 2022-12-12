From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use stripped-down python27
Date: Mon, 12 Dec 2022 18:35:42 +0000
Message-ID: <205815.c1347041307@nixpkgs.nixlore.dev>
In-Reply-To: <205815@nixpkgs.nixlore.dev>
References: <205815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205815#issuecomment-1347041307
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an initial PR mostly to use as a PoC. I want to eventually strip down `python27` used in `resholve` only on the minimum amount of libraries it needs. For now we still have most of the stdenv from `python27` included.

@ofborg build mons

CC @abathur
