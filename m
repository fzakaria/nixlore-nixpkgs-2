From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Thu, 17 Aug 2023 17:54:43 +0000
Message-ID: <249670.c1682722605@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1682722605
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the pipewire search issue could be fixed if we updated rohrkabel from v1.2 to v1.5? I tried but didn't have much luck.

Also, regarding it installing the headers and library, I've made a quick PR upstream that fixes the issue: https://github.com/maltejur/discord-screenaudio/pull/170. I'm pulling in a patch from that instead of removing the folders in `preFixup`.

One more thing, should we note that this requires `services.pipewire.enable` and `services.pipewire.pulse.enable`, as well as xdg-portals for the filepicker?
