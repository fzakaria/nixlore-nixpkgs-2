From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: 0.5.1 -> 17.0.0
Date: Sun, 16 May 2021 23:02:48 +0000
Message-ID: <123294.rc633151316@nixpkgs.nixlore.dev>
In-Reply-To: <123294.patch.7e00554a90e4@nixpkgs.nixlore.dev>
References: <123294@nixpkgs.nixlore.dev> <123294.patch.7e00554a90e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123294#discussion_r633151316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/stellar-core.nix b/pkgs/applications/blockchains/stellar-core.nix
> @@ -3,15 +3,15 @@
> [...]
> -  version = "0.5.1";
> +  version = "17.0.0";
>  
>  in stdenv.mkDerivation {
>    name = "${pname}-${version}";
>  
>    src = fetchgit {
>      url = "https://github.com/stellar/stellar-core.git";

Please use fetchFromGitHub.
