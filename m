From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmake: init at 2.6.7
Date: Fri, 17 Jun 2022 19:12:20 +0000
Message-ID: <177881.rc900442464@nixpkgs.nixlore.dev>
In-Reply-To: <177881.patch.c0a4c7c1f10f@nixpkgs.nixlore.dev>
References: <177881@nixpkgs.nixlore.dev> <177881.patch.c0a4c7c1f10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177881#discussion_r900442464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +let
> +in
> +stdenv.mkDerivation rec {
> +  pname = "xmake";
> +  version = "2.6.7";
> +
> +  src = fetchgit {
> +    url = "https://github.com/xmake-io/xmake";

Please use fetchFromGitHub
