From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipython: disable clipboard test on darwin
Date: Sat, 12 Feb 2022 12:34:32 +0000
Message-ID: <159516.c1037206732@nixpkgs.nixlore.dev>
In-Reply-To: <159516@nixpkgs.nixlore.dev>
References: <159516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159516#issuecomment-1037206732
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, its another of the parameters that would better not change hash if added with an empty list :-/  But... with `null` it wouldn't be extremely ugly and it would avoid rebuild except where needed (and failed anyway).
