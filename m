From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: 2.4.0 -> 2.4.1
Date: Tue, 11 Oct 2022 00:09:30 +0000
Message-ID: <195016.rc991713951@nixpkgs.nixlore.dev>
In-Reply-To: <195016.patch.e7c5b43452da@nixpkgs.nixlore.dev>
References: <195016@nixpkgs.nixlore.dev> <195016.patch.e7c5b43452da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195016#discussion_r991713951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -73,7 +70,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Linux port of FAR Manager v2, a program for managing files and archives in Windows operating systems";
>      homepage = "https://github.com/elfmz/far2l";
> -    license = licenses.gpl2Plus; # NOTE: might change in far2l repo soon, check next time
> +    license = licenses.gpl2Only; # NOTE: might change in far2l repo soon, check next time

Can the comment be dropped?
