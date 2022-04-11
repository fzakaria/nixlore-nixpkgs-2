From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glslViewer: 1.6.8 -> 2.0.5
Date: Mon, 11 Apr 2022 10:31:14 +0000
Message-ID: <164489.rc847179402@nixpkgs.nixlore.dev>
In-Reply-To: <164489.rc838031275@nixpkgs.nixlore.dev>
References: <164489@nixpkgs.nixlore.dev> <164489.rc838031275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164489#discussion_r847179402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
> @@ -1,53 +1,41 @@
> -{ lib, stdenv, fetchFromGitHub, glfw, pkg-config, libXrandr, libXdamage
> -, libXext, libXrender, libXinerama, libXcursor, libXxf86vm, libXi
> -, libX11, libGLU, python3Packages, ensureNewerSourcesForZipFilesHook
> -, Cocoa
> +{
> +    withFFMPG ? true,

Most of the time we don't expose flags for everything optional because it is often not well tested and bitrots over time.
