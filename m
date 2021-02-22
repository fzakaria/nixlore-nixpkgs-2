From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: set HOMEBREWDIR on macOS
Date: Mon, 22 Feb 2021 21:26:08 +0000
Message-ID: <112441.c783685658@nixpkgs.nixlore.dev>
In-Reply-To: <112441@nixpkgs.nixlore.dev>
References: <112441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112441#issuecomment-783685658
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If mandoc is made to be a alternative to man-db for NixOS, I'd rather integration happen through a more appropriately named variable than HOMEBREWDIR. Use NIX_* if an environment variable is Nix-specific, or ideally an upstreamable solution could be figured out.

Yes, I think so, too. I've already experimented with this and have a working solution that I use on my local system using [this patch for CVS mandoc](https://github.com/openlab-aux/vuizvui/blob/master/pkgs/sternenseemann/patches/mandoc-nix-store.patch) and [this module](https://github.com/openlab-aux/vuizvui/blob/master/modules/user/sternenseemann/documentation/mandoc.nix). I'm currently waiting to be approved on the mandoc mailing list so I can get some feedback on the patch from upstream.
