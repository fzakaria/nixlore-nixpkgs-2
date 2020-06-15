From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/stagit gopher
Date: Mon, 15 Jun 2020 15:19:20 +0000
Message-ID: <90502.rc440253589@nixpkgs.nixlore.dev>
In-Reply-To: <90502.patch.9a8e69f734b6@nixpkgs.nixlore.dev>
References: <90502@nixpkgs.nixlore.dev> <90502.patch.9a8e69f734b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90502#discussion_r440253589
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/stagit-gopher/default.nix b/pkgs/development/tools/stagit-gopher/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, libgit2, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +                    name = "stagit-gopher";

You should be using `pname` here.
