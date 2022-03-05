From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: add modemManagerFlags option
Date: Sat, 05 Mar 2022 13:54:49 +0000
Message-ID: <162894.rc820106396@nixpkgs.nixlore.dev>
In-Reply-To: <162894.patch.8d89b038ec54@nixpkgs.nixlore.dev>
References: <162894@nixpkgs.nixlore.dev> <162894.patch.8d89b038ec54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162894#discussion_r820106396
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -395,6 +395,12 @@ in {
>            for more details.
>          '';
>        };
> +
> +      modemManagerFlags = mkOption {
> +        type = types.string;

This should be a list of strings.
