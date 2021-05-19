From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hackage2nix: user error (Error in $: Failed reading: not a valid json value. Expecting object value at '}')
Date: Wed, 19 May 2021 00:13:43 +0000
Message-ID: <123600.c843649448@nixpkgs.nixlore.dev>
In-Reply-To: <123600@nixpkgs.nixlore.dev>
References: <123600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123600#issuecomment-843649448
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you rerun with `--show-trace`. Also note that `overlays` should be passed as its own option and not in the `config` set.
