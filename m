From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Tue, 11 Oct 2022 15:58:02 +0000
Message-ID: <195521.rc992515821@nixpkgs.nixlore.dev>
In-Reply-To: <195521.rc992364463@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev> <195521.rc992364463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#discussion_r992515821
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -6,6 +6,14 @@ let
>    cfg = config.programs.steam;
>  
>    steam = pkgs.steam.override {
> +    extraPackages = pkgs: [

Whoops, that's absolutely correct, fixed.
