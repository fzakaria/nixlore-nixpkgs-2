From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.spacy: 3.0.5 -> 3.0.6
Date: Tue, 18 May 2021 09:30:14 +0000
Message-ID: <123461.rc634207908@nixpkgs.nixlore.dev>
In-Reply-To: <123461.rc634179036@nixpkgs.nixlore.dev>
References: <123461@nixpkgs.nixlore.dev> <123461.rc634179036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123461#discussion_r634207908
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -24,11 +24,11 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "20f033b3d9fbd02389d8f828cebcd3a42aee3e17ed4c2d56c6d5163af83a9cee";
> +    hash = "sha256-w3CnpG0BtYjY1fmdjV42s8usRRJjg1b6Qw9/Urs6iJc=";
>    };
>  
>    buildInputs = [ cython ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [

I agree, but that is unrelated to this PR. I’ll do another PR for that if I find the time.
