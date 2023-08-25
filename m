From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genemichaels: init
Date: Fri, 25 Aug 2023 16:04:54 +0000
Message-ID: <251393.rc1305851610@nixpkgs.nixlore.dev>
In-Reply-To: <251393.patch.cc515a6e015f@nixpkgs.nixlore.dev>
References: <251393@nixpkgs.nixlore.dev> <251393.patch.cc515a6e015f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251393#discussion_r1305851610
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/genemichaels/default.nix b/pkgs/development/tools/rust/genemichaels/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = pname;
> +    rev = "158bb8eb705b073d84562554c1a6a63eedd44c6b";
> +    hash = "sha256-rAJYukxptasexZzwWgtGlUbHhyyI6OJvSzVxGLBO9vM=";
> +  };
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes."markdown-1.0.0-alpha.5" = "sha256-pjIKzXvRKoMfFVIyIXdm+29vvUzCHiJ0rrZgr4K+Ih8=";
> +  };

Why is this necessary, the `Cargo.lock` file is in the repository?
