From: "starkertyp" <starkertyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen-icons: Including package causes `gtk-update-icon-cache: The generated cache was invalid.` error
Date: Sun, 13 Dec 2026 09:55:00 +0000
Message-ID: <594966.c7670109394@nixpkgs.nixlore.dev>
In-Reply-To: <594966@nixpkgs.nixlore.dev>
References: <594966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594966#issuecomment-7670109394
X-GitHub-Login: starkertyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gtk.iconCache.enable = false;` is a quick workaround that should allow the system to build in the meantime.
