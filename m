From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Sun, 31 Jul 2022 07:30:02 +0000
Message-ID: <181723.rc933940089@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933914455@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933914455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r933940089
X-GitHub-Login: keksbg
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

I'll implement what Sandro recommended (i.e. LF between `version` and `src`) instead of this.
