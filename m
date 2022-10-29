From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] retroarch,libretro: general improvements
Date: Sat, 29 Oct 2022 11:12:38 +0000
Message-ID: <198271.c1295805630@nixpkgs.nixlore.dev>
In-Reply-To: <198271@nixpkgs.nixlore.dev>
References: <198271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198271#issuecomment-1295805630
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-patch approach didn't work sadly. It works once you start the RetroArch, but if you close the program it tries to load whatever is set in your `~/.config/retroarch/retroarch.cfg` (that is possible out-of-date).

I am going back to use the patch again, but this looks like a bug upstream.
