From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Mon, 22 Feb 2021 14:59:38 +0000
Message-ID: <113957.rc580316930@nixpkgs.nixlore.dev>
In-Reply-To: <113957.rc579906069@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev> <113957.rc579906069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#discussion_r580316930
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -160,15 +160,9 @@ in
>          customSessions = mkOption {
>            type = types.listOf (types.submodule {
>              options = {
> -              wmName = mkOption {

Unfortunately I don't think that works because the option is in a submodule. I added an assertion.
