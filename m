From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-cli: init at 2016-03-23
Date: Sun, 09 Aug 2020 19:22:44 +0000
Message-ID: <94874.rc467619246@nixpkgs.nixlore.dev>
In-Reply-To: <94874.patch.764de4224e77@nixpkgs.nixlore.dev>
References: <94874@nixpkgs.nixlore.dev> <94874.patch.764de4224e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94874#discussion_r467619246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +                  libgcrypt
> +                  zlib
> +                  readline
> +                  libconfig
> +                  lua
> +                  jansson
> +                ];
> +

please run nixfmt on this, the formatting is very odd
