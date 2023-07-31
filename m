From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Mon, 31 Jul 2023 08:26:46 +0000
Message-ID: <180175.c1657906143@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-1657906143
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's already an issue (kind of): https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/issues/1220 https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/issues/1034

Reading through those. Are we using the mentioned `-s` flag? If so, maybe we can remove it? Running `nm-online -s` manually hangs for me, while `nm-online` (without `-s`) seems to work correctly.
