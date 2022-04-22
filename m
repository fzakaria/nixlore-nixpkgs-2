From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mg,oed,oksh: fix cross-compilation
Date: Fri, 22 Apr 2022 15:40:57 +0000
Message-ID: <169428.rc856356147@nixpkgs.nixlore.dev>
In-Reply-To: <169428.patch.15427feaeb18@nixpkgs.nixlore.dev>
References: <169428@nixpkgs.nixlore.dev> <169428.patch.15427feaeb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169428#discussion_r856356147
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/oksh/default.nix b/pkgs/shells/oksh/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchFromGitHub }:
> +{ stdenv, lib, fetchFromGitHub, buildPackages }:

Can you remove the buildpackages again?
