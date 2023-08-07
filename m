From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zig.hook` probably shouldn't rely on `-Dcpu=baseline`
Date: Mon, 07 Aug 2023 14:18:26 +0000
Message-ID: <247719.c1667949259@nixpkgs.nixlore.dev>
In-Reply-To: <247719@nixpkgs.nixlore.dev>
References: <247719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247719#issuecomment-1667949259
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed I need to look at this cross-compilation issue too, because I don't remember if there is an explicit setting like `-Dhost-cpu` and `-Dtarget-cpu`.

There is the issue of reproducibility too. This set of default flags fixed some nasty miscompilations, as explained in the links.
