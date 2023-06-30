From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sedlex: 3.1 -> 3.2
Date: Fri, 30 Jun 2023 07:10:15 +0000
Message-ID: <240597.rc1247516328@nixpkgs.nixlore.dev>
In-Reply-To: <240597.patch.c6bbe4e80c3c@nixpkgs.nixlore.dev>
References: <240597@nixpkgs.nixlore.dev> <240597.patch.c6bbe4e80c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240597#discussion_r1247516328
X-GitHub-Login: vbgl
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

Is this hash correct?
