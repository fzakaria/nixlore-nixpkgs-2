From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_11: patch to recognize Genode platform triples
Date: Sun, 14 Feb 2021 14:23:49 +0000
Message-ID: <112990.rc575816205@nixpkgs.nixlore.dev>
In-Reply-To: <112990.patch.deed9b9f3c9e@nixpkgs.nixlore.dev>
References: <112990@nixpkgs.nixlore.dev> <112990.patch.deed9b9f3c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112990#discussion_r575816205
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/llvm.nix b/pkgs/development/compilers/llvm/11/llvm.nix
> @@ -35,6 +35,8 @@ in stdenv.mkDerivation (rec {
>    src = fetch pname "0a5mb65xa5bal8q6cb37xgkqis2bip87fsafgq3wbsva9cjprn6c";
>    polly_src = fetch "polly" "1smrqm9s0r2g9h0v0nil6y9wn2ih4l5bddk4dhgn538ngc7cxpq8";
>  
> +  patches = [ ./llvm-genode.patch ];

Any links to upstream discussions of Genode support?
