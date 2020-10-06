From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add realtime-scheduling option
Date: Tue, 06 Oct 2020 16:25:46 +0000
Message-ID: <99697.rc500433413@nixpkgs.nixlore.dev>
In-Reply-To: <99697.rc500029093@nixpkgs.nixlore.dev>
References: <99697@nixpkgs.nixlore.dev> <99697.rc500029093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99697#discussion_r500433413
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -68,6 +68,38 @@ in
>        core-shell.enable = mkEnableOption "GNOME Shell services";
>        core-utilities.enable = mkEnableOption "GNOME core utilities";
>        games.enable = mkEnableOption "GNOME games";
> +
> +      experimental-features = {

Ah, OK, fair enough. Carry on :)
