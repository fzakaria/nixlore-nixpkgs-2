From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: 2018-07-27 -> 2020-12-31
Date: Tue, 06 Apr 2021 00:11:10 +0000
Message-ID: <116501.rc607404710@nixpkgs.nixlore.dev>
In-Reply-To: <116501.rc594968932@nixpkgs.nixlore.dev>
References: <116501@nixpkgs.nixlore.dev> <116501.rc594968932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116501#discussion_r607404710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
> @@ -11,29 +11,30 @@ let
>    appimagekit_src = fetchFromGitHub {
>      owner = "AppImage";
>      repo = "AppImageKit";
> -    rev = "b0859501df61cde198b54a317c03b41dbafc98b1";
> -    sha256 = "0qqg79jw9w9rs8c2w3lla4kz62ihafrf7jm370pp1dl8y2i81jzg";
> +    rev = "8bbf694455d00f48d835f56afaa1dabcd9178ba6";
> +    sha256 = "sha256-pqg+joomC5CI9WdKP/h/XKPsruMgZEaIOjPLOqnNPZw=";
> +    fetchSubmodules = true;

> Is there a way to only fetch the one submodule and not the other?

Not that I am aware of.
