From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litehtml: don't search for non-existant gumbo cmake config
Date: Tue, 28 Mar 2023 12:27:23 +0000
Message-ID: <223361.rc1150528773@nixpkgs.nixlore.dev>
In-Reply-To: <223361.patch.ac70a8418753@nixpkgs.nixlore.dev>
References: <223361@nixpkgs.nixlore.dev> <223361.patch.ac70a8418753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223361#discussion_r1150528773
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/litehtml/default.nix b/pkgs/development/libraries/litehtml/default.nix
> @@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
>      hash = "sha256-9571d3k8RkzEpMWPuIejZ7njLmYstSwFUaSqT3sk6uQ=";
>    };
>  
> +  # Don't search for non-existant gumbo cmake config

could you also write that this affects dependencies? so we don't accidentally remove it
