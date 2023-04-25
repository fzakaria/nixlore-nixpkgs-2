From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 25 Apr 2023 08:47:14 +0000
Message-ID: <221628.rc1176205206@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1176205206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/jnr-posix/default.nix b/pkgs/development/java-modules/jnr-posix/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pname = "jnr-posix";
> +  version = "3.1.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "jnr";
> +    repo = "jnr-posix";
> +    rev = "jnr-posix-${version}";
> +    hash = "sha512-NI2u2H5dxp+spyZbbzJeiV3FS38TMDmDqjjZzllZVp2qsbKkvv9+szeobh9Zb7dsIfRxhAQgZvw8rjNXbGmzSw==";

Why are we using sha512?
