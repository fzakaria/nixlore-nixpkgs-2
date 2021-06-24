From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snakemake: 6.0.5 -> 6.5.0
Date: Thu, 24 Jun 2021 15:33:56 +0000
Message-ID: <127829.rc658058677@nixpkgs.nixlore.dev>
In-Reply-To: <127829.rc657759904@nixpkgs.nixlore.dev>
References: <127829@nixpkgs.nixlore.dev> <127829.rc657759904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127829#discussion_r658058677
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connection-pool/default.nix b/pkgs/development/python-modules/connection-pool/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "connection-pool";
> +  version = "0.0.3";
> +  disabled = !isPy3k;
> +
> +  # tests are missing from the PyPi tarball

This comment is the unwanted one. Seems like it just got copied over from stopit.
