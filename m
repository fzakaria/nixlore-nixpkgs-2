From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengrm-ngram: init at 1.3.11, phonetisaurus: init at 2020-07-31
Date: Sat, 01 Aug 2020 18:22:59 +0000
Message-ID: <94465.rc463987113@nixpkgs.nixlore.dev>
In-Reply-To: <94465.patch.59c0d1f3ad19@nixpkgs.nixlore.dev>
References: <94465@nixpkgs.nixlore.dev> <94465.patch.59c0d1f3ad19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94465#discussion_r463987113
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opengrm-ngram/default.nix b/pkgs/development/libraries/opengrm-ngram/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ openfst ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Library to make and modify n-gram language models encoded as weighted finite-state transducers";
> +    homepage = "http://www.openfst.org/twiki/bin/view/GRM/NGramLibrary";
> +    license = licenses.mit;

> It is an open source project distributed under the Apache license. 

```suggestion
    license = licenses.asl2;
```

As seen on the homepage.
