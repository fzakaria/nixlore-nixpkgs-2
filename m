From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stone-kingdoms: init at 0.5.0
Date: Sat, 15 Jul 2023 17:45:27 +0000
Message-ID: <240975.c1636839944@nixpkgs.nixlore.dev>
In-Reply-To: <240975@nixpkgs.nixlore.dev>
References: <240975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240975#issuecomment-1636839944
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, unfree things aren't built by Hydra (ofborg refuses too), therefore the package would not be cached.

Second, my idea is that possibly the assets can be substituted for other assets, like Doom games, where you can download other assets and run them on the same engine.

Therefore, it is not interesting to force the "vendoring" of the unfree assets.

As an example, recently @PedroHLC packaged `johnny-reborn`.
