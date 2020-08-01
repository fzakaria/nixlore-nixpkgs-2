From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengrm-ngram: init at 1.3.11, phonetisaurus: init at 2020-07-31
Date: Sat, 01 Aug 2020 18:19:18 +0000
Message-ID: <94465.rc463986786@nixpkgs.nixlore.dev>
In-Reply-To: <94465.patch.d29b7d91d925@nixpkgs.nixlore.dev>
References: <94465@nixpkgs.nixlore.dev> <94465.patch.d29b7d91d925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94465#discussion_r463986786
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27138,6 +27138,10 @@ in
>  
>    openfst = callPackage ../development/libraries/openfst {};
>  
> +  opengrm-ngram = callPackage ../development/libraries/opengrm-ngram {};
> +
> +  phonetisaurus = callPackage ../development/libraries/phonetisaurus {};

All three are related so I keep them together.
