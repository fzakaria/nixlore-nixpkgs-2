From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsForQt5.plasmaMobileGear: 21.08 -> 22.04
Date: Fri, 13 May 2022 14:42:42 +0000
Message-ID: <153329.rc872477864@nixpkgs.nixlore.dev>
In-Reply-To: <153329.patch.8056dd08c69b@nixpkgs.nixlore.dev>
References: <153329@nixpkgs.nixlore.dev> <153329.patch.8056dd08c69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153329#discussion_r872477864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/neochat.nix b/pkgs/applications/plasma-mobile/neochat.nix
> @@ -28,15 +28,6 @@
>  
>  mkDerivation rec {
>    pname = "neochat";
> -  version = "22.02";
> -
> -  src = fetchFromGitLab {

Please remove the unused fetchFromGitLab from inputs.
