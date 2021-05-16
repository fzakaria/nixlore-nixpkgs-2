From: "robwhitaker" <robwhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] godot: 3.2.2 -> 3.3.2
Date: Sun, 16 May 2021 01:23:57 +0000
Message-ID: <123126.rc633026184@nixpkgs.nixlore.dev>
In-Reply-To: <123126.rc632984525@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev> <123126.rc632984525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126#discussion_r633026184
X-GitHub-Login: robwhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -7,16 +7,17 @@ let
>    options = {
>      touch = libXi != null;
>      pulseaudio = false;
> +    udev = false;

Looks like my hunch was right. Should build with or without `libudev` now.
