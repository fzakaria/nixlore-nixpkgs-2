From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gsl,tbb: split output
Date: Mon, 30 Jan 2023 16:00:37 +0000
Message-ID: <212787.rc1090823574@nixpkgs.nixlore.dev>
In-Reply-To: <212787.patch.092c2b3dead3@nixpkgs.nixlore.dev>
References: <212787@nixpkgs.nixlore.dev> <212787.patch.092c2b3dead3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212787#discussion_r1090823574
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsl/default.nix b/pkgs/development/libraries/gsl/default.nix
> @@ -9,10 +9,16 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-3LD71DBIgyt1f/mUJpGo3XACbV2g/4VgHlJof23us0s=";
>    };
>  
> +  outputs = [ "out" "dev" ];

Most common convention is placing outputs above `src`, see https://github.com/jtojnar/nixpkgs-hammering/blob/0c54b7121a21f79e580773a46fc8d51482dc1d1c/explanations/attribute-ordering.md.
