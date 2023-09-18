From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spglib: 2.0.2 -> 2.1.0
Date: Mon, 18 Sep 2023 19:59:46 +0000
Message-ID: <255644.rc1329214521@nixpkgs.nixlore.dev>
In-Reply-To: <255644.rc1328853436@nixpkgs.nixlore.dev>
References: <255644@nixpkgs.nixlore.dev> <255644.rc1328853436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255644#discussion_r1329214521
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spglib/default.nix b/pkgs/development/libraries/spglib/default.nix
> @@ -1,20 +1,22 @@
> [...]
> +  version = "2.1.0"; # N.B: if you change this, please update: pythonPackages.spglib
>  
>    src = fetchFromGitHub {
>      owner = "spglib";
>      repo = "spglib";
>      rev = "v${version}";
> -    sha256 = "sha256-8Voepj35CMbboL3Dc55Gc4+OLPTTSgqVQuvNcRQsqmU=";
> +    sha256 = "sha256-EL3jkzyurc8fnzk9kAdTaEtLfLlLtmaVDFwChfCDOrQ=";

`grep -R 'sha256 = "sha256' pkgs | wc -l` yields 7863 results. This should simply be done by a search-and-replace script.
