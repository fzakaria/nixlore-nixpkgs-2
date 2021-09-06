From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 06 Sep 2021 14:37:38 +0000
Message-ID: <136101.c913697380@nixpkgs.nixlore.dev>
In-Reply-To: <136101@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#issuecomment-913697380
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... I didn't manage to start `sway` on my machine and I don't really know how to understand the source of the problem. One my final guess is that both `SDL_VIDEODRIVER` and `QT_QPA_PLATFORM` need to be unsetted (or unset `SDL_VIDEODRIVER` and set `QT_QPA_PLATFORM=xcb`), but I'm pretty certain this won't help.
