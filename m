From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix nscd for plugins which depends on dbus
Date: Tue, 16 Aug 2022 10:55:32 +0000
Message-ID: <186760.rc946625821@nixpkgs.nixlore.dev>
In-Reply-To: <186760@nixpkgs.nixlore.dev>
References: <186760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186760#discussion_r946625821
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -80,7 +88,10 @@ in
>          serviceConfig =

The comment above this should be modified/removed, because it won't be true anymore
