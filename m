From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 06 Aug 2022 17:20:14 +0000
Message-ID: <177578.rc939552910@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935030334@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935030334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r939552910
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,75 @@
> +{ godot-mono
> +, lib
> +, nuget-to-nix
> +, path
> +, stdenv
> +}:
> +
> +# This script generates deps.nix in your current directory. To use it, simply do:

Actually, I think I understand what to do here.
