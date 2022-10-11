From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Tue, 11 Oct 2022 13:57:28 +0000
Message-ID: <195521.rc992364943@nixpkgs.nixlore.dev>
In-Reply-To: <195521.rc992364463@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev> <195521.rc992364463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#discussion_r992364943
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -6,6 +6,14 @@ let
>    cfg = config.programs.steam;
>  
>    steam = pkgs.steam.override {
> +    extraPackages = pkgs: [

(judging from https://github.com/NixOS/nixpkgs/blob/440405af3b5f52d35362c2b3501888d7c728e2b4/pkgs/games/steam/fhsenv.nix#L3)
