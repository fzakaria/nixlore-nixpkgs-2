From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Wed, 13 Sep 2023 17:03:56 +0000
Message-ID: <242480.rc1324814878@nixpkgs.nixlore.dev>
In-Reply-To: <242480.patch.7c83c3035a48@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev> <242480.patch.7c83c3035a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#discussion_r1324814878
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starruler2/engine.nix b/pkgs/games/starruler2/engine.nix
> @@ -0,0 +1,81 @@
> [...]
> +  libXxf86vm,
> +  openal,
> +  which,
> +  zlib,
> +}:
> +stdenv.mkDerivation {
> +  pname = "starruler2-engine";
> +  version = "2022-05-27";

why not space between `version` and `src` ? There's one in `data.nix`. I personally prefer with space, it makes it more readable to me
