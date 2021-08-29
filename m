From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Sun, 29 Aug 2021 19:46:55 +0000
Message-ID: <136103.rc698061926@nixpkgs.nixlore.dev>
In-Reply-To: <136103.rc698035881@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev> <136103.rc698035881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#discussion_r698061926
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +let
> +  version = "0.13.0";
> +in
> +stdenv.mkDerivation {
> +  pname = "build2";
> +  inherit version;
> +
> +  src = fetchurl {

b bdep and bpkg arent much use standalone as far as i can tell
I do not have enough know-how to correctly understand you first point.
