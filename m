From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Thu, 21 Oct 2021 00:54:17 +0000
Message-ID: <142371.rc733244434@nixpkgs.nixlore.dev>
In-Reply-To: <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r733244434
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchFromGitHub, stdenv, pkgs }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2.2.5";
> +  name = "quickemu";

```suggestion
```

You don't have to change `name`: it defaults to `${pname}-${version}`.
