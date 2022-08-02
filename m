From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh: fix build
Date: Tue, 02 Aug 2022 13:01:23 +0000
Message-ID: <183913.rc935559808@nixpkgs.nixlore.dev>
In-Reply-To: <183913.patch.fa60985d57fc@nixpkgs.nixlore.dev>
References: <183913@nixpkgs.nixlore.dev> <183913.patch.fa60985d57fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183913#discussion_r935559808
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -84,6 +85,17 @@ stdenv.mkDerivation rec {
>  
>    mesonFlags = [ "-Dsystemd=true" "-Dcompositor=${phoc}/bin/phoc" ];
>  
> +  patches = [
> +    (fetchpatch {

Please add a comment "build: Adjust to polkit version changes" to describe the patch.
