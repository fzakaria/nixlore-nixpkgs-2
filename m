From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Wed, 18 Oct 2023 02:55:45 +0000
Message-ID: <249670.c1767537401@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1767537401
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated this package to 1.9.1 and also switched it to qt6 to use pipewire 0.3 for wayland.

I'm also experiencing the app logging me out each time when I close it. Funnily enough, enabling the vencord plugin also doesn't work, but it seems that the plugin is also turned off on restart, and it seemingly doesn't save. Perhaps this is something to report to upstream?
