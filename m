From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ParallelPipes: init at 0.005
Date: Thu, 26 Nov 2020 10:50:36 +0000
Message-ID: <104975.rc530940732@nixpkgs.nixlore.dev>
In-Reply-To: <104975.patch.707abc0fbe74@nixpkgs.nixlore.dev>
References: <104975@nixpkgs.nixlore.dev> <104975.patch.707abc0fbe74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104975#discussion_r530940732
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15706,6 +15706,22 @@ let
> [...]
> +    version = "0.005";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/S/SK/SKAJI/Parallel-Pipes-0.005.tar.gz";
> +      sha256 = "44bd9e2be33d7b314f81c9b886a95d53514689090635f9fad53181f2d3051fd5";
> +    };
> +    buildInputs = [ ModuleBuildTiny ];
> +    meta = {
> +      homepage = https://github.com/skaji/Parallel-Pipes;

```suggestion
      homepage = "https://github.com/skaji/Parallel-Pipes";
```
