From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Wed, 21 Jun 2023 13:16:42 +0000
Message-ID: <185825.rc1236988875@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc1235263351@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc1235263351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r1236988875
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/generic.nix b/pkgs/games/fteqw/generic.nix
> @@ -0,0 +1,55 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname buildFlags buildInputs nativeBuildInputs postFixup;
> +  version = "unstable-2022-08-09";
> +  src = fetchsvn {
> +    url = "https://svn.code.sf.net/p/fteqw/code/trunk";
> +    rev = "6303";
> +    sha256 = "sha256-tSTFX59iVUvndPRdREayKpkQ+YCYKCMQe2PXZfnTgPQ=";
> +  };

Thanks for the styling tip, I've fixed that up.
