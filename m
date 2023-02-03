From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ecwolf: remove obsolete build steps & fix executable not being added to `PATH`
Date: Fri, 03 Feb 2023 20:58:32 +0000
Message-ID: <213856.c1416395529@nixpkgs.nixlore.dev>
In-Reply-To: <213856@nixpkgs.nixlore.dev>
References: <213856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213856#issuecomment-1416395529
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the `ecwolf` executable is installed in `$out/games` instead of `$out/bin` so executing the desktop file will fail to find `ecwolf` in `$PATH`

So... a `ln -s $out/{games,bin}` hack at worst?
