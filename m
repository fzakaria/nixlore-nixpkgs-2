From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-racket: init at 2021-12-11
Date: Wed, 25 Aug 2021 14:49:38 +0000
Message-ID: <131833.rc695830985@nixpkgs.nixlore.dev>
In-Reply-To: <131833.rc695615739@nixpkgs.nixlore.dev>
References: <131833@nixpkgs.nixlore.dev> <131833.rc695615739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131833#discussion_r695830985
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chez-racket/default.nix b/pkgs/development/compilers/chez-racket/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "unstable-2021-07-09";
> +
> +  src = fetchFromGitHub {
> +    owner  = "racket";
> +    repo   = "ChezScheme";
> +    rev    = "f1f2294be7809bbc15c05af6f7a99e2b47070c18";
> +    sha256 = "wXjPyTKqIifRKoeBOn+G+pq9QK/1suTe5VqqZNanSOI=";
> +    fetchSubmodules = true;

I took a look at it and it does not seem trivial unfortunately.
