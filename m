From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cg3: init at version 1.3.7
Date: Tue, 23 Aug 2022 17:21:26 +0000
Message-ID: <188011.rc952921227@nixpkgs.nixlore.dev>
In-Reply-To: <188011.rc952609918@nixpkgs.nixlore.dev>
References: <188011@nixpkgs.nixlore.dev> <188011.rc952609918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188011#discussion_r952921227
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cg3/default.nix b/pkgs/development/interpreters/cg3/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cg3";
> +  version = "1.3.7";
> +
> +  src = fetchurl {
> +    url = "https://github.com/GrammarSoft/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";

newbie mistake, will fix
