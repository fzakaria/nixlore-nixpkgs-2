From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm: 1.10 -> 1.13
Date: Sun, 14 May 2023 02:37:40 +0000
Message-ID: <223073.rc1193064199@nixpkgs.nixlore.dev>
In-Reply-To: <223073.patch.9b45302cab5b@nixpkgs.nixlore.dev>
References: <223073@nixpkgs.nixlore.dev> <223073.patch.9b45302cab5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223073#discussion_r1193064199
X-GitHub-Login: legendofmiracles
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

nixpkgs convention is to leave it as it currently is, otherwise looks good to me
