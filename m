From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Fri, 29 Oct 2021 04:52:36 +0000
Message-ID: <143525.c954428556@nixpkgs.nixlore.dev>
In-Reply-To: <143525@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#issuecomment-954428556
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that libtorch-bin builds on darwin, and the install_name rewriting is correct (and much cleaner this way, thanks!)

Not sure how to test, as I don't see any consumers of libtorch on the darwin side. But the darwin-specific changes LGTM
