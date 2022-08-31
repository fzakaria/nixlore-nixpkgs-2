From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update pytorch (1.12.1), torchaudio (1.13.1), torchvision (0.12.1)
Date: Wed, 31 Aug 2022 22:12:02 +0000
Message-ID: <189013.rc960066355@nixpkgs.nixlore.dev>
In-Reply-To: <189013.rc960048029@nixpkgs.nixlore.dev>
References: <189013@nixpkgs.nixlore.dev> <189013.rc960048029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189013#discussion_r960066355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10918,14 +10918,14 @@ in {
>    toposort = callPackage ../development/python-modules/toposort { };
>  
>    torch = callPackage ../development/python-modules/torch {
> +    cudaPackages = pkgs.cudaPackages_11_6;

Dropped per discussion in the nix cuda room.
