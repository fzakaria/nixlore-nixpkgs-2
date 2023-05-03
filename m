From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 01:18:24 +0000
Message-ID: <229551.c1532343793@nixpkgs.nixlore.dev>
In-Reply-To: <229551@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#issuecomment-1532343793
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a good way to add the steam libraries so it can properly launch modded steam games?

I think you would need to run it inside the Steam FHS environment.  I think letting the user opt to launch `r2modman` via `steam-run` is the best option.

(I've just been using this to install mods, and then launch the game from Steam.)
