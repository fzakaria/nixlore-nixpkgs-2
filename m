From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sun, 29 Aug 2021 23:53:55 +0000
Message-ID: <120015.rc698090670@nixpkgs.nixlore.dev>
In-Reply-To: <120015.rc694666644@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.rc694666644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r698090670
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/find-libs.nix b/nixos/modules/system/boot/find-libs.nix
> @@ -0,0 +1,46 @@
> +{ writeShellScriptBin, patchelf }:

find-libs gets removed in a later commit. The rust program handles that work now.
