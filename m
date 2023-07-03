From: "tennix" <tennix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sox: use fetchgit instead of sourceforge unreliable snapshot url
Date: Mon, 03 Jul 2023 23:33:28 +0000
Message-ID: <241106.rc1251338225@nixpkgs.nixlore.dev>
In-Reply-To: <241106.patch.908a6c4ad9f8@nixpkgs.nixlore.dev>
References: <241106@nixpkgs.nixlore.dev> <241106.patch.908a6c4ad9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241106#discussion_r1251338225
X-GitHub-Login: tennix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/audio/sox/default.nix b/pkgs/applications/misc/audio/sox/default.nix
> @@ -39,8 +39,13 @@ stdenv.mkDerivation rec {
>    pname = "sox";
>    version = "unstable-2021-05-09";
>  
> -  src = fetchzip {
> -    url = "https://sourceforge.net/code-snapshots/git/s/so/sox/code.git/sox-code-42b3557e13e0fe01a83465b672d89faddbe65f49.zip";
> +  src = fetchgit {

This resulted url (https://sourceforge.net/code-snapshots/git/s/so/sox/code.git/sox-code-42b3557e13e0fe01a83465b672d89faddbe65f49.zip) returned 404
