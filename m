From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.39.7 -> 1.40.1
Date: Sun, 13 Dec 2026 15:57:00 +0000
Message-ID: <601905.rc4904918294@nixpkgs.nixlore.dev>
In-Reply-To: <601905.patch.6a5c82e28e4d@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.patch.6a5c82e28e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4904918294
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213155700.vppaRjmlAgIxQvAwCNCdwU3yP9aaHRLPlFIR96APjDc@z>

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -128,11 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
>    # FIXME: Try enabling this once the default linux kernel is at least 6.7
>    doCheck = false; # needs bcachefs module loaded on builder
>  
> -  preCheck = lib.optionalString (!fuseSupport) ''
> -    rm tests/test_fuse.py
> -  '';
> -  checkFlags = [ "BCACHEFS_TEST_USE_VALGRIND=no" ];
> -

The file and the variable don't exist anymore.
