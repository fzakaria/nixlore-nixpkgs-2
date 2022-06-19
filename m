From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 23:15:11 +0000
Message-ID: <177578.rc901169949@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156705@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901169949
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -19,30 +19,48 @@
> [...]
> -    touch = libXi != null;
> -    pulseaudio = false;
> -    udev = withUdev;
> -  };
> -in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (self:
> +{

Sure, I can relocate the brace.
