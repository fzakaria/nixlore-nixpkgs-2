From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add nixos tests with names starting by A or B to all relevant packages
Date: Mon, 05 Apr 2021 02:49:28 +0000
Message-ID: <118442.rc606894455@nixpkgs.nixlore.dev>
In-Reply-To: <118442.patch.f541bfbc929e@nixpkgs.nixlore.dev>
References: <118442@nixpkgs.nixlore.dev> <118442.patch.f541bfbc929e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118442#discussion_r606894455
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -81,6 +82,9 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  passthru.tests = {
> +    smoke-test = nixosTests.bitcoind;
> +  };

@Ekleog can you add a newline after this block? in all files
