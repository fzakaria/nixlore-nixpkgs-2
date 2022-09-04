From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Sun, 04 Sep 2022 13:34:27 +0000
Message-ID: <189318.rc962315345@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc962312048@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc962312048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r962315345
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
> @@ -29,3 +29,25 @@ jobs:
>            signingKey: '${{ secrets.CACHIX_SIGNING_KEY }}'
>        - name: Building NixOS manual
>          run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
> +      - name: Compare DocBook and MD manuals

> what do you propose we do instead

I don't understand why it needs to be a PR check?
