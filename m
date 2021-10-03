From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sun, 03 Oct 2021 12:39:30 +0000
Message-ID: <136909.rc720822856@nixpkgs.nixlore.dev>
In-Reply-To: <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r720822856
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -21,15 +21,13 @@ let
>  
>        isAllowed = mkOption {
>          type = types.bool;
> -        default = null;

cc @NixOS/pantheon
