From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Thu, 09 Feb 2023 19:25:20 +0000
Message-ID: <215551.rc1101925126@nixpkgs.nixlore.dev>
In-Reply-To: <215551.patch.7944544336d7@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.patch.7944544336d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1101925126
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "+7SIZdvkdMYVgeklbqU0MHKc1VJnk9opqhsCmkg6bcI=";
> +  };
> +
> +  postUnpack = ''(
> +    cd "$sourceRoot/subprojects"
> +    cp -R --no-preserve=mode,ownership ${unity} unity
> +  )'';

If we fetch the source, the normal build flow documented in the project README.md
already handles the subprojects.
