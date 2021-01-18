From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Qt: Do not require mkDerivation
Date: Mon, 18 Jan 2021 19:47:54 +0000
Message-ID: <108888.rc559768798@nixpkgs.nixlore.dev>
In-Reply-To: <108888.patch.13e3ec0d58a5@nixpkgs.nixlore.dev>
References: <108888@nixpkgs.nixlore.dev> <108888.patch.13e3ec0d58a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108888#discussion_r559768798
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -39,6 +40,7 @@ stdenv.mkDerivation {
>  
>    name = "qtbase-${version}";
>    inherit qtCompatVersion src version;
> +  inherit debug;

What does this option do? In https://github.com/NixOS/nixpkgs/pull/109239/files#diff-a178028d8bf3d9cb5c68fe3e5856be45f904bc22e1b9c6f938ed3c7c386026fdR259 there was a configure flag require to have debug symbols.
