From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Thu, 24 Aug 2023 07:09:37 +0000
Message-ID: <236916.rc1303898518@nixpkgs.nixlore.dev>
In-Reply-To: <236916.rc1299814899@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.rc1299814899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1303898518
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "dagger";
> +    repo = "dagger";
> +    rev = "v${version}";
> +    hash = "sha256-9QQ6aDCkTWNq5KOSGF6FH6UQrOYa51ctW3CMcGrCJAQ=";
> +  } + "/sdk/python";

hnswlib should be helpful.
hnswlib is a C++ header library, but also provides a python module.
https://github.com/NixOS/nixpkgs/blob/8d56c1fe5a61939290694404947fa4127e7ced2f/pkgs/development/python-modules/hnswlib/default.nix
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/hnswlib/default.nix
