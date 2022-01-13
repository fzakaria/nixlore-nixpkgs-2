From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/heisenbridge: Add to modules-list.nix
Date: Thu, 13 Jan 2022 11:17:57 +0000
Message-ID: <154831.rc783864061@nixpkgs.nixlore.dev>
In-Reply-To: <154831.rc783858597@nixpkgs.nixlore.dev>
References: <154831@nixpkgs.nixlore.dev> <154831.rc783858597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154831#discussion_r783864061
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -23,7 +23,7 @@ let
>  in
>  {
>    options.services.heisenbridge = {
> -    enable = mkEnableOption "the Matrix<->IRC bridge";
> +    enable = mkEnableOption "A bouncer-style Matrix IRC bridge";

No, I like it the way it is. Almost the same formulation as the matrix-appservice-irc btw.
