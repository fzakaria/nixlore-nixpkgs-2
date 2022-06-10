From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: fix Python 3.10 module build
Date: Fri, 10 Jun 2022 18:46:28 +0000
Message-ID: <175665.rc894808884@nixpkgs.nixlore.dev>
In-Reply-To: <175665.rc886342125@nixpkgs.nixlore.dev>
References: <175665@nixpkgs.nixlore.dev> <175665.rc886342125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175665#discussion_r894808884
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4769,6 +4769,7 @@ in {
>  
>    ledger = (toPythonModule (pkgs.ledger.override {
>      usePython = true;
> +    boost = pkgs.boost179; # Current default boost (1.77) doesn’t work with Python 3.10.

done in edfc49fbcf9e0884754f8a2cc406ba731e29baff
