From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.gcadapter-oc-kmod: 1.4 -> unstable-2021-12-11
Date: Mon, 23 May 2022 18:33:56 +0000
Message-ID: <174121.r982202134@nixpkgs.nixlore.dev>
In-Reply-To: <174121@nixpkgs.nixlore.dev>
References: <174121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174121#pullrequestreview-982202134
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like the only necessary change is the -Wno-declaration-after-statement added to the makefile, so it should also be possible to add that to cflags and remain on a tagged release. Either way, LGTM

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
