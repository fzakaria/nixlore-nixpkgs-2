From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox segfaults immediately when started (if using hardened NixOS profile)
Date: Sun, 13 Sep 2020 19:07:12 +0000
Message-ID: <97898.c691711282@nixpkgs.nixlore.dev>
In-Reply-To: <97898@nixpkgs.nixlore.dev>
References: <97898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97898#issuecomment-691711282
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And it works just fine for me.

Are you also on 20.09?

> What kind of environment are you running in?

Since upgrading to 20.09, this issue appears on both of my machines. One has an Intel 7200U and uses integrated graphics. The other has an AMD 3900X and an RX 590.

Firefox worked fine on 20.03.

> Anything in `LD_LIBRARY_PATH` or `LD_PRELOAD` that
could interfere with this?

I don't manually set LD_LIBRARY_PATH or LD_PRELOAD, if that's what you mean.
