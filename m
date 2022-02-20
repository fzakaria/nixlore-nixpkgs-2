From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 14:13:40 +0000
Message-ID: <160960.rc810632367@nixpkgs.nixlore.dev>
In-Reply-To: <160960.patch.19ca270d695e@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.patch.19ca270d695e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810632367
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/multimc.desktop b/pkgs/games/multimc/multimc.desktop
> @@ -0,0 +1,18 @@
> +[Desktop Entry]

You can probably use `makeDesktopItem` for this instead.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/make-desktopitem/default.nix
