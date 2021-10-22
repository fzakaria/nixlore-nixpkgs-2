From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnuradio: various updates
Date: Fri, 22 Oct 2021 11:50:11 +0000
Message-ID: <142557.rc734471509@nixpkgs.nixlore.dev>
In-Reply-To: <142557.rc734464059@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev> <142557.rc734464059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557#discussion_r734471509
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -45,14 +46,14 @@
>  , pname ? "gnuradio"
>  , versionAttr ? {
>    major = "3.9";
> -  minor = "2";
> +  minor = "3";
>    patch = "0";
>  }
>  , fetchSubmodules ? false

In the past we had some GR versions using a bundled dependency and some versions not. Now all versions are using the unbundled submodule dependency, so indeed this can be removed.
