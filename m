From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Tue, 10 May 2022 12:33:36 +0000
Message-ID: <172299.c1122331803@nixpkgs.nixlore.dev>
In-Reply-To: <172299@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#issuecomment-1122331803
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! Thank you!

Might be good to check they at least run on x11, sdl compat repo suggests some apps may need env flags?  Not sure need to sort if they work on Wayland since they never did before, although some may need to force the x11 video driver, for example.

Also games/wargus/stratagus I think you want `(lib.getDev SDL)` not `(lib.getDev) SDL`.
