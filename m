From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phosh: 0.23 -> 0.25.1
Date: Fri, 03 Mar 2023 13:44:29 +0000
Message-ID: <219355.rc1124473622@nixpkgs.nixlore.dev>
In-Reply-To: <219355.patch.2455dfab0da8@nixpkgs.nixlore.dev>
References: <219355@nixpkgs.nixlore.dev> <219355.patch.2455dfab0da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219355#discussion_r1124473622
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -97,11 +97,6 @@ stdenv.mkDerivation rec {
>      "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
>    ];
>  
> -  postPatch = ''
> -    chmod +x build-aux/post_install.py

File no longer exists in upstream.
