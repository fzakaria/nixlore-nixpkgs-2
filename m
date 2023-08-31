From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackvoxel: init at 2.5
Date: Thu, 31 Aug 2023 10:07:27 +0000
Message-ID: <242445.rc1311405431@nixpkgs.nixlore.dev>
In-Reply-To: <242445.rc1305958114@nixpkgs.nixlore.dev>
References: <242445@nixpkgs.nixlore.dev> <242445.rc1305958114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242445#discussion_r1311405431
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blackvoxel/default.nix b/pkgs/games/blackvoxel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, imagemagick # for icon for desktop item
> +, glew110
> +, SDL
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "blackvoxel";
> +  version = "2.50";

I would suggest just leaving the version as it is, so 2.50, so that if there is an update to 2.51 we're prepared
