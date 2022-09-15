From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Thu, 15 Sep 2022 17:14:25 +0000
Message-ID: <188322.rc972245711@nixpkgs.nixlore.dev>
In-Reply-To: <188322.patch.1b8e3d4dbced@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev> <188322.patch.1b8e3d4dbced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#discussion_r972245711
X-GitHub-Login: sikmir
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

4.0.4 is out
