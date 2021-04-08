From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE audio control tray icon is gone when using pipewire
Date: Thu, 08 Apr 2021 06:47:59 +0000
Message-ID: <117966.c815497218@nixpkgs.nixlore.dev>
In-Reply-To: <117966@nixpkgs.nixlore.dev>
References: <117966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117966#issuecomment-815497218
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sidenote: `sound.enable = true` should be removed from your config, according to #102547. I think it enables ALSA. 

Kind of annoying, but similar to how `networking.wireless.enable` should be false if using `networking.wireless.iwd.enable`.
