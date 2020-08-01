From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengrm-ngram: init at 1.3.11, phonetisaurus: init at 2020-07-31
Date: Sat, 01 Aug 2020 18:27:10 +0000
Message-ID: <94465.rc463987419@nixpkgs.nixlore.dev>
In-Reply-To: <94465.rc463987160@nixpkgs.nixlore.dev>
References: <94465@nixpkgs.nixlore.dev> <94465.rc463987160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94465#discussion_r463987419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/phonetisaurus/default.nix b/pkgs/development/libraries/phonetisaurus/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ python3 openfst ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Framework for Grapheme-to-phoneme models for speech recognition using the OpenFst framework";
> +    inherit (src.meta) homepage;

To the github repo.
