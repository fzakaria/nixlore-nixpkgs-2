From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Godot 4.0 Package
Date: Sun, 27 Jun 2021 07:02:52 +0000
Message-ID: <128279.rc659274404@nixpkgs.nixlore.dev>
In-Reply-To: <128279.patch.ee97051a4dc3@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev> <128279.patch.ee97051a4dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279#discussion_r659274404
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot4/default.nix b/pkgs/development/tools/godot4/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  options = {
> +    touch = libXi != null;
> +    pulseaudio = false;
> +    udev = withUdev;
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "godot4";
> +  version = "4.0-dev";

I think the convention is 'unstable-<date>' for the version.
