From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ndiswrapper: 1.62-pre -> 1.63
Date: Tue, 17 Nov 2020 19:33:18 +0000
Message-ID: <103124.rc525432808@nixpkgs.nixlore.dev>
In-Reply-To: <103124.patch.0788a95557f3@nixpkgs.nixlore.dev>
References: <103124@nixpkgs.nixlore.dev> <103124.patch.0788a95557f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103124#discussion_r525432808
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ndiswrapper/default.nix b/pkgs/os-specific/linux/ndiswrapper/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, kernel, perl, kmod, libelf }:
>  let
> -  version = "1.62-pre";
> +  version = "1.63";

Where does this version number come from? The latest tag on GitHub is v1.61 and the latest commit to the README is "Updated version to 1.61".

If this version is valid and there doesn't exist a tag on GitHub, please add a short comment to the version that reminds people to also update the `rev` of the source.
