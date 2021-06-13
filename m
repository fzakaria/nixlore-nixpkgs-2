From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filezilla: add wrapGAppsHook
Date: Sun, 13 Jun 2021 18:42:51 +0000
Message-ID: <126765.rc650562540@nixpkgs.nixlore.dev>
In-Reply-To: <126765.patch.a34db244436e@nixpkgs.nixlore.dev>
References: <126765@nixpkgs.nixlore.dev> <126765.patch.a34db244436e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126765#discussion_r650562540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
> @@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
>      pugixml
>      sqlite
>      tinyxml
> +    wrapGAppsHook

it goes into nativeBuildInputs
