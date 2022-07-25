From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hydra: 1.1.1 -> 1.2.0, python310Packages.omegaconf: 2.1.1 -> 2.2.2
Date: Mon, 25 Jul 2022 13:08:20 +0000
Message-ID: <181328.c1194026017@nixpkgs.nixlore.dev>
In-Reply-To: <181328@nixpkgs.nixlore.dev>
References: <181328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181328#issuecomment-1194026017
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin Thank you for reviewing. I integrated your suggestions but also refactored the python antlr runtime packages a bit. I don't want to bump the antlr4 or antlr4 python runtime versions generally to avoid breakage of other packages so I just added version 4.8 for the python runtime
