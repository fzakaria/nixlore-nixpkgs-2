From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxHeaders: 5.12 -> 5.14
Date: Sun, 19 Sep 2021 15:27:20 +0000
Message-ID: <136358.c922491777@nixpkgs.nixlore.dev>
In-Reply-To: <136358@nixpkgs.nixlore.dev>
References: <136358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136358#issuecomment-922491777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach to reverting won't work (I believe), as normal 3-way merge will auto-resolve it the "wrong" way.  I... suppose it's off-topic to explain in depth why.  A simple rebase (to some commit past PR #138465) would auto-resolve it the "right" way ™️
