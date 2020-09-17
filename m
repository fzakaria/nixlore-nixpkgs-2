From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: twemoji-color-font: Use release tarball font instead of building from source to reduce build times?
Date: Thu, 17 Sep 2020 01:06:28 +0000
Message-ID: <97871.c693746487@nixpkgs.nixlore.dev>
In-Reply-To: <97871@nixpkgs.nixlore.dev>
References: <97871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97871#issuecomment-693746487
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think in practice this is still not going to address the root issue that the calling of inkscape is highly inefficient.

Even with the 5x speedup I found in https://github.com/eosrei/twemoji-color-font/issues/83 it'd still take 20 minutes to build it though.

If somebody goes through the effort of fixing it upstream, we may want to consider switching back to fully-from-source. But there are 1000s of open-source tasks higher than this on my list :)
