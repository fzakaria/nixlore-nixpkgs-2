From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add test for firejail
Date: Sat, 08 Aug 2020 00:15:48 +0000
Message-ID: <94878.rc467335069@nixpkgs.nixlore.dev>
In-Reply-To: <94878.rc467211265@nixpkgs.nixlore.dev>
References: <94878@nixpkgs.nixlore.dev> <94878.rc467211265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94878#discussion_r467335069
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firejail.nix b/nixos/tests/firejail.nix
> @@ -0,0 +1,67 @@
> [...]
> +        mkdir my-secrets && echo s3cret > my-secrets/secret
> +
> +        echo publ1c > public
> +
> +        mkdir -p .config/firejail
> +        echo 'blacklist ''${HOME}/my-secrets' > .config/firejail/globals.local
> +      '';
> +    };

:+1:
