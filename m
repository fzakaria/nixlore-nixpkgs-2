From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picocom: 3.1 -> 3.2a
Date: Wed, 23 Dec 2020 15:02:38 +0000
Message-ID: <107379.rc548000816@nixpkgs.nixlore.dev>
In-Reply-To: <107379.rc547458398@nixpkgs.nixlore.dev>
References: <107379@nixpkgs.nixlore.dev> <107379.rc547458398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107379#discussion_r548000816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/picocom/default.nix b/pkgs/tools/misc/picocom/default.nix
> @@ -1,36 +1,50 @@
> -{ stdenv, fetchFromGitHub, makeWrapper, lrzsz, IOKit }:
> +{ stdenv
> +, fetchFromGitHub
> +, installShellFiles
> +, lrzsz
> +, IOKit ? null

There is no reason to do this.
