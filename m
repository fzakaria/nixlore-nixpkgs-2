From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm: 1.10 -> 1.13
Date: Wed, 17 May 2023 18:15:02 +0000
Message-ID: <223073.rc1196897648@nixpkgs.nixlore.dev>
In-Reply-To: <223073.rc1193064199@nixpkgs.nixlore.dev>
References: <223073@nixpkgs.nixlore.dev> <223073.rc1193064199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223073#discussion_r1196897648
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/clifm/default.nix b/pkgs/applications/file-managers/clifm/default.nix
> @@ -21,11 +25,11 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  meta = with lib; {
> +  meta = {

Fixed,
I've also updated to the last version 1.12 instead of 1.11

Thanks so much @legendofmiracles for your nice review!
