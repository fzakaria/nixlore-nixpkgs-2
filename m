From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlaunch: init at 1.3.13
Date: Mon, 27 Sep 2021 16:53:16 +0000
Message-ID: <139411.rc716875071@nixpkgs.nixlore.dev>
In-Reply-To: <139411.patch.a4d82688b03b@nixpkgs.nixlore.dev>
References: <139411@nixpkgs.nixlore.dev> <139411.patch.a4d82688b03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139411#discussion_r716875071
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rlaunch/default.nix b/pkgs/applications/misc/rlaunch/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, pkgs

please inherit them from `xorg` inside `all-packages.nix`
```suggestion
, libX11
, libXft
, libXinerama
```
