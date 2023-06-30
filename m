From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sedlex: 3.1 -> 3.2
Date: Fri, 30 Jun 2023 07:15:12 +0000
Message-ID: <240597.rc1247520759@nixpkgs.nixlore.dev>
In-Reply-To: <240597.rc1247516328@nixpkgs.nixlore.dev>
References: <240597@nixpkgs.nixlore.dev> <240597.rc1247516328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240597#discussion_r1247520759
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sedlex/default.nix b/pkgs/development/ocaml-modules/sedlex/default.nix
> @@ -11,12 +11,9 @@
> [...]
> -      version = "3.1";
> -      sha256 = "sha256-qG8Wxd/ATwoogeKJDyt5gkGhP5Wvc0j0mMqcoVDkeq4=";
> -    } else {
> -      version = "3.0";
> -      sha256 = "sha256-+4ggynMznVfjviMBjXil8CXdMByq4kSmDz6P2PyEETA=";
> +    {
> +      version = "3.2";
> +      sha256 = "sha256-wu4PcMuTBdUWOzKwcls8kEEOVRPnJi7IcKEbAvM5t6E=";

Hm, looks like there might be something weird going on with the release; the release-mail I got from GitHub says the tag points at https://github.com/ocaml-community/sedlex/commit/d126b58b3cf8acdb03a89f85e3db27e140526c8f, but it looks like it's been updated to https://github.com/ocaml-community/sedlex/commit/a1362bd69aec6877cb9f3b950c7f4e591e2d69ee since? I'll update it.
