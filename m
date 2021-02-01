From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobby: unstable-2020-12-29 -> 0.6.0 and rename from gobby5
Date: Mon, 01 Feb 2021 11:47:19 +0000
Message-ID: <111544.rc567762876@nixpkgs.nixlore.dev>
In-Reply-To: <111544.patch.c90bed57e377@nixpkgs.nixlore.dev>
References: <111544@nixpkgs.nixlore.dev> <111544.patch.c90bed57e377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111544#discussion_r567762876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gobby/default.nix b/pkgs/applications/editors/gobby/default.nix
> @@ -6,7 +6,7 @@ let
>    libinf = libinfinity.override { gtkWidgets = true; inherit avahiSupport; };
>  in stdenv.mkDerivation {
>    pname = "gobby";
> -  version = "unstable-2020-12-29";
> +  version = "0.6.0";

I think rev in fetchFromGitHub should be replaced with version.
