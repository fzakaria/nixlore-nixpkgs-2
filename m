From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use gtk3
Date: Thu, 24 Dec 2020 18:22:02 +0000
Message-ID: <107530.rc548677533@nixpkgs.nixlore.dev>
In-Reply-To: <107530.patch.022d7207fa04@nixpkgs.nixlore.dev>
References: <107530@nixpkgs.nixlore.dev> <107530.patch.022d7207fa04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107530#discussion_r548677533
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
> @@ -11,7 +11,8 @@
>  , ncurses
>  , readline
>  , withGui ? false
> -, gtk2 ? null
> +, gtk3 ? null
> +, wrapGAppsHook ? null

Why is this null by default? It should be in the standard nixpkgs set.
