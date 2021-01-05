From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "nixos/gnome3: don't install epiphany default"
Date: Tue, 05 Jan 2021 14:58:47 +0000
Message-ID: <108107.rc551984556@nixpkgs.nixlore.dev>
In-Reply-To: <108107.patch.6a12654363c8@nixpkgs.nixlore.dev>
References: <108107@nixpkgs.nixlore.dev> <108107.patch.6a12654363c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108107#discussion_r551984556
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -409,9 +409,7 @@ in
>          baobab

we need to add reverting https://github.com/NixOS/nixpkgs/commit/70dc25abd9a63ca3839c08bba8cba9e7bc974b04 also
