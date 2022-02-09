From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snakemake: init at 6.15.2
Date: Wed, 09 Feb 2022 18:25:36 +0000
Message-ID: <158709.rc802966999@nixpkgs.nixlore.dev>
In-Reply-To: <158709.rc802239750@nixpkgs.nixlore.dev>
References: <158709@nixpkgs.nixlore.dev> <158709.rc802239750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158709#discussion_r802966999
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snakemake/default.nix b/pkgs/development/python-modules/snakemake/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "snakemake";
> +  version = "6.15.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "snakemake";
> +    repo = pname;
> +    rev = "v" + version;

Done
