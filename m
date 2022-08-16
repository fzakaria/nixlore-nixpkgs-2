From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix nscd for plugins which depends on dbus
Date: Tue, 16 Aug 2022 14:22:36 +0000
Message-ID: <186760.rc946843721@nixpkgs.nixlore.dev>
In-Reply-To: <186760.rc946625821@nixpkgs.nixlore.dev>
References: <186760@nixpkgs.nixlore.dev> <186760.rc946625821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186760#discussion_r946843721
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -80,7 +88,10 @@ in
>          serviceConfig =

Thanks, I updated the comment
