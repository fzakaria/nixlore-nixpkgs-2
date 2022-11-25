From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocksFull: 20.03 -> unstable-2023-01-17
Date: Fri, 25 Nov 2022 16:51:16 +0000
Message-ID: <194674.rc1032602274@nixpkgs.nixlore.dev>
In-Reply-To: <194674.patch.7b8093a01a6f@nixpkgs.nixlore.dev>
References: <194674@nixpkgs.nixlore.dev> <194674.patch.7b8093a01a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194674#discussion_r1032602274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/codeblocks/default.nix b/pkgs/applications/editors/codeblocks/default.nix
> @@ -1,81 +1,91 @@
> [...]
> -with lib;
> -
>  stdenv.mkDerivation rec {
> -  name = "${pname}-${lib.optionalString contribPlugins "full-"}${version}";
> -  version = "20.03";
>    pname = "codeblocks";
> +  version = "unstable-2022-11-02";
> +  name = "${pname}-${lib.optionalString contribPlugins "full-"}${version}";

Please do not overwrite name and split this into name and version
