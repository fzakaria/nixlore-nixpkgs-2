From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: 4.5.2 -> 4.5.4
Date: Mon, 09 May 2022 15:19:43 +0000
Message-ID: <172104.c1121240934@nixpkgs.nixlore.dev>
In-Reply-To: <172104@nixpkgs.nixlore.dev>
References: <172104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172104#issuecomment-1121240934
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, shouldn't we add desktopItem? It seems that the one generated lacks an icon somehow. Or is it just in my system?

Something you could try (as there is only one icon available on `$out/share/icons`) is to move it to `$out/share/pixmaps/whalebird.png` and see if that solves it.
