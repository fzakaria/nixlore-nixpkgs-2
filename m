From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnuradio: various updates
Date: Fri, 22 Oct 2021 11:37:22 +0000
Message-ID: <142557.rc734464059@nixpkgs.nixlore.dev>
In-Reply-To: <142557.patch.58025e85871f@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev> <142557.patch.58025e85871f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557#discussion_r734464059
X-GitHub-Login: SuperSandro2000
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

Why do we need this option?
