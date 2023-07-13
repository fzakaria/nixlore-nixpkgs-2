From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Thu, 13 Jul 2023 19:22:03 +0000
Message-ID: <218923.rc1262969945@nixpkgs.nixlore.dev>
In-Reply-To: <218923.patch.2995a890b547@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev> <218923.patch.2995a890b547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#discussion_r1262969945
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/cli.nix b/pkgs/tools/security/bitwarden/cli.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, buildNpmPackage
> +, nodejs_18
> +, fetchFromGitHub
> +, python3
> +}:

```suggestion
{ lib
, stdenv
, buildNpmPackage
, nodejs_18
, fetchFromGitHub
, python3
, darwin
}:
```

Add required arguments `stdenv` and `darwin` for above review item
