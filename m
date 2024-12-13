From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c-lolcat: init at 1.4
Date: Fri, 13 Dec 2024 19:00:34 +0000
Message-ID: <225482.rc1884362837@nixpkgs.nixlore.dev>
In-Reply-To: <225482.patch.3d08a3ca48f3@nixpkgs.nixlore.dev>
References: <225482@nixpkgs.nixlore.dev> <225482.patch.3d08a3ca48f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225482#discussion_r1884362837
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/c-lolcat/default.nix b/pkgs/tools/misc/c-lolcat/default.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "c-lolcat";

There is already a package called `clolcat`.

Let's call this one `lolcat-c` instead? According to the repo it's called like that in Ubuntu as well.

```suggestion
  pname = "lolcat-c";
```
