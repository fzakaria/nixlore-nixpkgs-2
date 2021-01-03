From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ViennaRNA: init at 2.4.17
Date: Sun, 03 Jan 2021 08:51:55 +0000
Message-ID: <108219.rc550976510@nixpkgs.nixlore.dev>
In-Reply-To: <108219.rc550900862@nixpkgs.nixlore.dev>
References: <108219@nixpkgs.nixlore.dev> <108219.rc550900862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108219#discussion_r550976510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/viennarna/default.nix b/pkgs/applications/science/molecular-dynamics/viennarna/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    url = "https://www.tbi.univie.ac.at/RNA/download/sourcecode/2_4_x/${pname}-${version}.tar.gz";
> +    sha256 = "08f1h2a8fn1s2zwf1244smiydhgwxgcnzy6irpdlmpvwygv0irmi";
> +  };
> +
> +  buildInputs = [
> +    gsl
> +    mpfr
> +    perl

if anything is in PATH and is run at build time it is native but if you tested it is fine.
