From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: init at 0.103.0
Date: Wed, 06 Jul 2022 11:38:21 +0000
Message-ID: <179335.rc914736521@nixpkgs.nixlore.dev>
In-Reply-To: <179335.rc914585904@nixpkgs.nixlore.dev>
References: <179335@nixpkgs.nixlore.dev> <179335.rc914585904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179335#discussion_r914736521
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/common.nix b/pkgs/tools/security/semgrep/common.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "semgrep-interfaces";
> +    rev = "a64a45034ea428ecbe9da6bd849a4f1cfd23cdd2";
> +    sha256 = "sha256-eatuyA5xyfZVHCmHvZIzQK2c5eEWUEZd9LumJQtk8+s=";
> +  };
> +
> +  # fetch pre-built semgrep-core since the ocaml build is complex and relies on
> +  # the opam package manager at some point
> +  coreRelease = fetchzip {

It's already set...
https://github.com/NixOS/nixpkgs/pull/179335/files/4396f4a400e579bc378e24a1eb5ca0842555fbac#diff-07798afc837f982618c7933e3886da82693744f0130bb39ae91e6e06ce84fc0aR20

I've not found anyone setting it within the `fetchzip` yet. Some of the fetchers don't even support meta
