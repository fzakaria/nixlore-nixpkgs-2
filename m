From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pantheon: make it possible to remove core packages
Date: Wed, 01 Jun 2022 16:00:11 +0000
Message-ID: <175620.rc886978461@nixpkgs.nixlore.dev>
In-Reply-To: <175620.patch.2375fac93dfb@nixpkgs.nixlore.dev>
References: <175620@nixpkgs.nixlore.dev> <175620.patch.2375fac93dfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175620#discussion_r886978461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
> @@ -214,7 +215,7 @@ in
>          gnome-settings-daemon

I am still a bit uncertain about what should be possible to disable. Maybe we should not allow disabling certain core packages such as elementary-settings-daemon and g-s-d, and maybe gala – I would expect the session to be horribly broken without them. And if someone wants to disable those, they are probably better off not using Pantheon or GNOME in the first place.
