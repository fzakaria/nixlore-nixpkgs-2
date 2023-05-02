From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: enable wayland
Date: Tue, 02 May 2023 21:08:53 +0000
Message-ID: <228061.rc1183053445@nixpkgs.nixlore.dev>
In-Reply-To: <228061.rc1182116912@nixpkgs.nixlore.dev>
References: <228061@nixpkgs.nixlore.dev> <228061.rc1182116912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228061#discussion_r1183053445
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -98,6 +112,9 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags =

It's very hard for me to test this since I do not own a Darwin machine
