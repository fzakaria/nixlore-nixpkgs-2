From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nnpdf: init at 4.0.4
Date: Sun, 15 May 2022 17:46:02 +0000
Message-ID: <173156.rc873202003@nixpkgs.nixlore.dev>
In-Reply-To: <173156.patch.ba683b36bae5@nixpkgs.nixlore.dev>
References: <173156@nixpkgs.nixlore.dev> <173156.patch.ba683b36bae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173156#discussion_r873202003
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5719,6 +5719,10 @@ in {
>  
>    nltk = callPackage ../development/python-modules/nltk { };
>  
> +  nnpdf = toPythonModule (pkgs.nnpdf.override {
> +    python3 = python;

If I remember correctly only
```suggestion
    python3 = self.python;
```
works.
