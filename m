From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsyncd: build on darwin
Date: Thu, 21 Jan 2021 12:01:38 +0000
Message-ID: <109981.rc561826342@nixpkgs.nixlore.dev>
In-Reply-To: <109981.rc560344757@nixpkgs.nixlore.dev>
References: <109981@nixpkgs.nixlore.dev> <109981.rc560344757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109981#discussion_r561826342
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/lsyncd/default.nix b/pkgs/applications/networking/sync/lsyncd/default.nix
> @@ -37,7 +41,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/axkibe/lsyncd";
>      description = "A utility that synchronizes local directories with remote targets";
>      license = licenses.gpl2;
> -    platforms = platforms.linux;

Done!
