From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mg,oed,oksh: fix cross-compilation
Date: Thu, 21 Apr 2022 16:05:52 +0000
Message-ID: <169428.rc855355899@nixpkgs.nixlore.dev>
In-Reply-To: <169428.rc854647450@nixpkgs.nixlore.dev>
References: <169428@nixpkgs.nixlore.dev> <169428.rc854647450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169428#discussion_r855355899
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mg/default.nix b/pkgs/applications/editors/mg/default.nix
> @@ -1,5 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, pkg-config, ncurses, buildPackages }:
> -
> +let

Do you mean moving `isCross` to arguments?
