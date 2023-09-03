From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rot8: init at 0.1.5
Date: Sun, 03 Sep 2023 21:57:09 +0000
Message-ID: <253177.rc1314322276@nixpkgs.nixlore.dev>
In-Reply-To: <253177.rc1314315679@nixpkgs.nixlore.dev>
References: <253177@nixpkgs.nixlore.dev> <253177.rc1314315679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253177#discussion_r1314322276
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rot8/default.nix b/pkgs/tools/misc/rot8/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rot8";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "efernau";
> +    repo = pname;
> +    rev = "7ed926f6d94a999cd2cb702af9f3de0f566095b1";

I tried using the tag initially, but it fails to build in that case, because https://github.com/efernau/rot8/archive/v0.1.5.tar.gz returns: `the given path has multiple possibilities: #<Git::Ref:0x00007fbc93169890>, #<Git::Ref:0x00007fbc931696b0>`.
