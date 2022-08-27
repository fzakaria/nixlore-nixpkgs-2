From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] magnifier: init (and new maintainer)
Date: Sat, 27 Aug 2022 17:34:16 +0000
Message-ID: <188449.rc956606019@nixpkgs.nixlore.dev>
In-Reply-To: <188449.rc956605896@nixpkgs.nixlore.dev>
References: <188449@nixpkgs.nixlore.dev> <188449.rc956605896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188449#discussion_r956606019
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/magnifier/default.nix b/pkgs/tools/security/magnifier/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "trailofbits";
> +    repo = "magnifier";
> +    rev = "27c849db162e509aa413bdd971d7c55e32bc00a3";
> +    sha256 = "sha256-yL71f3j9R52c1rFAsB9jPUoBASwdpyFeLSvSAAn9xms=";
> +  };
> +
> +  patches = [ ./no-vendored-llvm.patch ];

Basically, `dev` is for includes and libraries to link against, and `out` is for everything else. It should split them out automatically IIRC.
