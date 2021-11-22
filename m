From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Mon, 22 Nov 2021 22:03:45 +0000
Message-ID: <147036.rc754668799@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.ea39bd5ffbcc@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.ea39bd5ffbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r754668799
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uri-template/default.nix b/pkgs/development/python-modules/uri-template/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname = "uri_template";
> +  version = "1.1.0";
> +  owner = "plinss";

owner should be in src
