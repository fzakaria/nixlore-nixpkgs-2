From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Wed, 21 Jan 2026 15:53:39 +0000
Message-ID: <171666.rc2713208828@nixpkgs.nixlore.dev>
In-Reply-To: <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r2713208828
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-75yiKVZrR1vcCwKp4tDO4A9JB0KDM0MXPJ1N85kAaRk=";
>    };
>  
> -  outputs = [ "out" "man" "dev" ];
> +  outputs = [ "out" "dev" "man" ];

Done already in branch `master`.
