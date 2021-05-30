From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: build native modules
Date: Sun, 30 May 2021 02:10:17 +0000
Message-ID: <124907.rc642006613@nixpkgs.nixlore.dev>
In-Reply-To: <124907.rc642006292@nixpkgs.nixlore.dev>
References: <124907@nixpkgs.nixlore.dev> <124907.rc642006292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124907#discussion_r642006613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -1,6 +1,8 @@
>  { lib, fetchFromGitHub
>  , makeWrapper, makeDesktopItem, mkYarnPackage
> -, electron, element-web
> +, electron_12, element-web

Why can't we overwrite the element in inputs instead of changing multiple occurrences of it throughout the file?
