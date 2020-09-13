From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hacksaw: init as 1.0.4
Date: Sun, 13 Sep 2020 16:38:23 +0000
Message-ID: <97891.rc487550324@nixpkgs.nixlore.dev>
In-Reply-To: <97891.rc487549683@nixpkgs.nixlore.dev>
References: <97891@nixpkgs.nixlore.dev> <97891.rc487549683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97891#discussion_r487550324
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hacksaw/default.nix b/pkgs/tools/misc/hacksaw/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config python3 ];
> +
> +  buildInputs = [ libXrandr libX11 ];
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-HRYTiccXU8DboAwZAr2gfzXUs8igSiFDpOEGtHpI0dA=";

Done
