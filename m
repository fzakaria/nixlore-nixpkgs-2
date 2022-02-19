From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ancient bitmap Lucida fonts are included when unfree packages and xserver are enabled
Date: Sat, 19 Feb 2022 10:45:47 +0000
Message-ID: <160740.c1045988999@nixpkgs.nixlore.dev>
In-Reply-To: <160740@nixpkgs.nixlore.dev>
References: <160740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160740#issuecomment-1045988999
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those have been part of the default X.org fonts for more than 20 years. It's only recently (after I figured out they were actually unfree) that they have been gated behind `nixpkgs.config.allowUnfree`.

Probably there's old X11 software relying on those to be available, so I'm not sure if it's safe to remove. If it were for me, I would dropped them: they have a stupid license and honestly there are much better (bitmap) fonts nowadays.
