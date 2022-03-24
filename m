From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Thu, 24 Mar 2022 14:12:34 +0000
Message-ID: <160343.rc834353177@nixpkgs.nixlore.dev>
In-Reply-To: <160343.rc834324021@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev> <160343.rc834324021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#discussion_r834353177
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/shotwell/default.nix b/pkgs/applications/graphics/shotwell/default.nix
> @@ -41,11 +41,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "shotwell";
> -  version = "0.30.14";
> +  version = "0.31.3";

I was running the update script with `GNOME_UPDATE_STABILITY=unstable`. We might just want to drop the commit.
