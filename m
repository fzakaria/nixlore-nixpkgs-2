From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: build native modules
Date: Sun, 30 May 2021 02:05:42 +0000
Message-ID: <124907.rc642006292@nixpkgs.nixlore.dev>
In-Reply-To: <124907.patch.297cd8aaf845@nixpkgs.nixlore.dev>
References: <124907@nixpkgs.nixlore.dev> <124907.patch.297cd8aaf845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124907#discussion_r642006292
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -1,6 +1,8 @@
>  { lib, fetchFromGitHub
>  , makeWrapper, makeDesktopItem, mkYarnPackage
> -, electron, element-web
> +, electron_12, element-web

Electron was updated to electron_13 on master. Reverting this to electron_12 will probably break Element's data if it was ever run on electron_13.
