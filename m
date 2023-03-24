From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: Fix X11 video / Vulkan hardware acceleration
Date: Fri, 24 Mar 2023 10:25:59 +0000
Message-ID: <222718.rc1147390358@nixpkgs.nixlore.dev>
In-Reply-To: <222718.patch.f01d7a521204@nixpkgs.nixlore.dev>
References: <222718@nixpkgs.nixlore.dev> <222718.patch.f01d7a521204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222718#discussion_r1147390358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -43,10 +44,13 @@ in stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ patchelf makeWrapper ];
>  
> +  dontWrapQtApps = true;

Can we save ourself parts of this file by using the qt wrapper?
