From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngrok: 2.3.40 -> 3.0.4
Date: Mon, 13 Jun 2022 20:31:57 +0000
Message-ID: <168505.rc896109781@nixpkgs.nixlore.dev>
In-Reply-To: <168505.patch.8e97f29c0122@nixpkgs.nixlore.dev>
References: <168505@nixpkgs.nixlore.dev> <168505.patch.8e97f29c0122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168505#discussion_r896109781
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8665,9 +8665,7 @@ with pkgs;
>  
>    neuron-notes = haskell.lib.compose.justStaticExecutables (haskell.lib.compose.generateOptparseApplicativeCompletion "neuron" haskellPackages.neuron);
>  
> -  ngrok = ngrok-2;
> -
> -  ngrok-2 = callPackage ../tools/networking/ngrok-2 { };
> +  ngrok = callPackage ../tools/networking/ngrok-3 { };

If we're dropping `-3` in the attributename, I'd say that `-3` should be dropped from the directory as well. Just to be consistent.
