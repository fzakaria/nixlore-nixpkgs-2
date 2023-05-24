From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] haskellPackages: update stackage and hackage
Date: Wed, 24 May 2023 22:09:14 +0000
Message-ID: <208421.rc1204806397@nixpkgs.nixlore.dev>
In-Reply-To: <208421.patch.4045943b6411@nixpkgs.nixlore.dev>
References: <208421@nixpkgs.nixlore.dev> <208421.patch.4045943b6411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208421#discussion_r1204806397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -1485,6 +1485,7 @@ broken-packages:
>    - Feval
>    - fez-conf
>    - ffeed
> +  - fft

I am not sure why fft was marked broken, it seems to build fine on hydra https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.fft.x86_64-linux

Edit: was looking at the wrong branch https://hydra.nixos.org/job/nixpkgs/haskell-updates/haskellPackages.fft.x86_64-linux

Seems to build on nixos-23.05. Since we need it for a haskell package I am going to create a PR removing this again.

https://github.com/NixOS/nixpkgs/pull/233884
