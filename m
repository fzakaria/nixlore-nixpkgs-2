From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Sun, 31 Jul 2022 14:19:10 +0000
Message-ID: <181723.rc933994107@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933914455@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933914455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r933994107
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +, xz
> +, zstd
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dwarfs";
> +  version = "0.6.1";
> +  src = fetchFromGitHub {

Oh, that's what I meant, no clue why I wrote so confusingly. Sorry!
