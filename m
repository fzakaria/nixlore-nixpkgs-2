From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verovio: init at 4.2.0
Date: Wed, 07 Jun 2023 14:11:18 +0000
Message-ID: <198613.rc1221669885@nixpkgs.nixlore.dev>
In-Reply-To: <198613.r1467786613@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev> <198613.r1467786613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613#discussion_r1221669885
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/verovio/default.nix b/pkgs/tools/audio/verovio/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "verovio";
> +  version = "3.12.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "rism-digital";
> +    repo = pname;
> +    rev = "version-${version}";
> +    sha256 = "sha256-1Tv9wHx4bu1NH0rG4Bsc0oa7eeWcWrkmJ3VnV9cjPxg=";

```suggestion
    hash = "sha256-1Tv9wHx4bu1NH0rG4Bsc0oa7eeWcWrkmJ3VnV9cjPxg=";
```
