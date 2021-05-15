From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] godot: 3.2.2 -> 3.3.2
Date: Sat, 15 May 2021 17:19:19 +0000
Message-ID: <123126.rc632984525@nixpkgs.nixlore.dev>
In-Reply-To: <123126.patch.d788ab3a1440@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev> <123126.patch.d788ab3a1440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126#discussion_r632984525
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -7,16 +7,17 @@ let
>    options = {
>      touch = libXi != null;
>      pulseaudio = false;
> +    udev = false;

Perhaps we could do
```suggestion
    udev = libudev != null;
```
like the `touch` option?
