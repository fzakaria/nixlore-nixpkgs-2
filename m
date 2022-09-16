From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Fri, 16 Sep 2022 06:51:26 +0000
Message-ID: <188322.rc972671708@nixpkgs.nixlore.dev>
In-Reply-To: <188322.rc972245711@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev> <188322.rc972245711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#discussion_r972671708
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,39 +1,179 @@
> [...]
> +, SkyLight
> +}:
>  
> -stdenv.mkDerivation rec {
> +let
>    pname = "yabai";
> -  version = "3.3.10";
> +  version = "4.0.2";

Updated to it.
