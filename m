From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutter: fix build
Date: Tue, 13 Apr 2021 03:41:59 +0000
Message-ID: <119205.rc612104899@nixpkgs.nixlore.dev>
In-Reply-To: <119205.rc611952075@nixpkgs.nixlore.dev>
References: <119205@nixpkgs.nixlore.dev> <119205.rc611952075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119205#discussion_r612104899
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/default.nix b/pkgs/desktops/gnome-3/core/mutter/default.nix
> @@ -84,6 +87,7 @@ let self = stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      desktop-file-utils
>      gettext
> +    mesa # needed for gbm

i don't even know what that is. i just applied the fix that was used in other packages :D

having a separate package sounds resonable
