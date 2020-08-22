From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discrete-scroll: init at 0.1.1
Date: Sat, 22 Aug 2020 05:07:09 +0000
Message-ID: <95768.rc475047470@nixpkgs.nixlore.dev>
In-Reply-To: <95768@nixpkgs.nixlore.dev>
References: <95768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95768#discussion_r475047470
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/discretescroll/default.nix b/pkgs/os-specific/darwin/discretescroll/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, lib, fetchFromGitHub, Cocoa }:
> +
> +## after launching for the first time, grant access for parent application (e.g. Terminal.app)
> +## from 'system preferences >> security & privacy >> accessibility'
> +## and then launch again
> +
> +stdenv.mkDerivation rec {
> +  pname = "discretescroll";

Why does the pname not match the repo name?
