From: "abueide" <abueide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Godot 4.0 Package
Date: Sun, 27 Jun 2021 17:31:27 +0000
Message-ID: <128279.rc659352780@nixpkgs.nixlore.dev>
In-Reply-To: <128279.rc659347269@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev> <128279.rc659347269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279#discussion_r659352780
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot4/server.nix b/pkgs/development/tools/godot4/server.nix
> @@ -0,0 +1,18 @@
> +{ godot, lib }:
> +godot.overrideAttrs (oldAttrs: rec {
> +  pname = "godot-server";
> +  sconsFlags = "target=release platform=server tools=no";

@SuperSandro2000 this file remains unchanged from the original godot package, so i'm not sure what it is supposed to be.
