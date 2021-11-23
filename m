From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Tue, 23 Nov 2021 12:46:24 +0000
Message-ID: <147036.rc755088953@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc754668799@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc754668799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r755088953
X-GitHub-Login: kvark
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

I thought I can just add my own variables here, which "owner" is meant to be
