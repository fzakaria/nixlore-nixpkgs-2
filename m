From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iotools: Init at 1.6
Date: Thu, 04 Feb 2021 20:25:20 +0000
Message-ID: <111632.rc570520961@nixpkgs.nixlore.dev>
In-Reply-To: <111632.rc569426395@nixpkgs.nixlore.dev>
References: <111632@nixpkgs.nixlore.dev> <111632.rc569426395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111632#discussion_r570520961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iotools/default.nix b/pkgs/tools/misc/iotools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "iotools";
> +  version = "1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "adurbin";
> +    repo = pname;
> +    rev = "18949fdc4dedb1da3f51ee83a582b112fb9f2c71";

I am not sure. This is usually only done if upstream does it.
