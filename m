From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teavpn2: init at unstable-2023-07-25
Date: Sat, 05 Aug 2023 04:28:40 +0000
Message-ID: <247271.rc1284964060@nixpkgs.nixlore.dev>
In-Reply-To: <247271.patch.286322cacf9e@nixpkgs.nixlore.dev>
References: <247271@nixpkgs.nixlore.dev> <247271.patch.286322cacf9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247271#discussion_r1284964060
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/teavpn2/default.nix b/pkgs/tools/networking/teavpn2/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv
> +, fetchFromGitHub
> +, lib
> +, ...
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "teavpn2-${version}";

`pname` is the name without the version so it should just be `teavpn2`
