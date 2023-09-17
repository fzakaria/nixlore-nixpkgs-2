From: "marte26" <marte26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Sun, 17 Sep 2023 19:20:44 +0000
Message-ID: <249670.c1722547210@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1722547210
X-GitHub-Login: marte26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, @huantianad I tried your patch but unfortunately it doesn't work. It gives a SIGSEGV (Address boundary error) the instant I start a stream, what did work was compiling the project using Qt6 instead of Qt5 (without the patch). Everything worked smoothly with that so I submitted a small PR upstream (maltejur/discord-screenaudio#181) to compile with Qt6 without any modifications.

Thank you so much for the help!

PS: I made a fork of your nixpkgs with a qt6 version of discord-screenaudio, it's probably terrible since I've never packaged software with Nix before, beware. ([marte26/nixpkgs](https://github.com/marte26/nixpkgs/tree/discord-screenaudio))
