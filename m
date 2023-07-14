From: "krupkat" <krupkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpano: init 0.16.1
Date: Fri, 14 Jul 2023 07:50:59 +0000
Message-ID: <243301.rc1263419451@nixpkgs.nixlore.dev>
In-Reply-To: <243301.rc1263042954@nixpkgs.nixlore.dev>
References: <243301@nixpkgs.nixlore.dev> <243301.rc1263042954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243301#discussion_r1263419451
X-GitHub-Login: krupkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xpano/default.nix b/pkgs/applications/graphics/xpano/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xpano";
> +  version = "0.16.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/krupkat/${pname}/releases/download/v${version}/${pname}-v${version}.tar.gz";

I have switched to fetchFromGitHub.
