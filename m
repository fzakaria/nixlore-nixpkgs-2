From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Mon, 18 Sep 2023 10:43:00 +0000
Message-ID: <249670.c1723158728@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1723158728
X-GitHub-Login: Astavie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested on my own pkgs flake 

https://github.com/Astavie/astapkgs/blob/main/discord-screenaudio.nix#L1

and qt6 does indeed work! when adding pkg-config to the native build inputs we don't even have to manually set the pipewire path as qt6's qtwebengine uses pipewire 3 as well
