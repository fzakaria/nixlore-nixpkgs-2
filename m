From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 5.11.0 -> 5.11.1
Date: Tue, 27 Jun 2023 09:28:20 +0000
Message-ID: <239529.rc1243424805@nixpkgs.nixlore.dev>
In-Reply-To: <239529.rc1242593328@nixpkgs.nixlore.dev>
References: <239529@nixpkgs.nixlore.dev> <239529.rc1242593328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239529#discussion_r1243424805
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
> @@ -35,7 +35,7 @@ in stdenv.mkDerivation rec {
>      owner = "paraview";
>      repo = "paraview";
>      rev = "v${version}";
> -    sha256 = "sha256-WvkKGl5lG+apX6m4ULVZZVtDsSUjEVXe/seh95b+LmI=";
> +    sha256 = "sha256-LatNHfiAqB2kqzERRnYae0WIXBb4nXQ79Be4kuh8NFQ=";

Well, it builds and runs, but what is the difference between `hash` and `sha256` here? I couldn't find info on it both in manual and Discourse.
