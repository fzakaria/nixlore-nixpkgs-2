From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: enable wayland
Date: Tue, 02 May 2023 22:13:38 +0000
Message-ID: <228061.rc1183097132@nixpkgs.nixlore.dev>
In-Reply-To: <228061.rc1182116912@nixpkgs.nixlore.dev>
References: <228061@nixpkgs.nixlore.dev> <228061.rc1182116912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228061#discussion_r1183097132
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -98,6 +112,9 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags =

I don’t use Blender on darwin, but I have a x86_64-darwin build machine I can do build and basic functionality testing on.
