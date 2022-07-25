From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: 3.5.1 -> 4.0.2
Date: Mon, 25 Jul 2022 12:34:13 +0000
Message-ID: <181628.r1049385404@nixpkgs.nixlore.dev>
In-Reply-To: <181628@nixpkgs.nixlore.dev>
References: <181628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181628#pullrequestreview-1049385404
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for updating this.

I personally would prefer to still patch the paths for `xset` etc.
Does this pull in `xset` etc as dependencies? That would be unfortunate. Then again, having `caffeine-ng` "just work" without having to install tools globally or explicitly adding them to the path for `caffeine-ng` is nice and leads to the expected behavior in all cases.
