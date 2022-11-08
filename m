From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svlint: 0.5.1 -> 0.6.0
Date: Tue, 08 Nov 2022 12:47:57 +0000
Message-ID: <200061.rc1016589791@nixpkgs.nixlore.dev>
In-Reply-To: <200061.rc1016045682@nixpkgs.nixlore.dev>
References: <200061@nixpkgs.nixlore.dev> <200061.rc1016045682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200061#discussion_r1016589791
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/svlint/default.nix b/pkgs/development/tools/analysis/svlint/default.nix
> @@ -5,16 +5,18 @@
> [...]
>      repo = "svlint";
>      rev = "v${version}";
> -    sha256 = "sha256-BgkzbKRcZkot3qkwPqSE9QkH3A3HNDuLjpFzKsU+Wb0=";
> +    sha256 = "sha256-dtfOSj0WnNyQLimXkSK+L8pWL/oc0nIugDyUmGaBP3w=";
>    };
>  
> -  cargoSha256 = "sha256-HeFh8H7IN3m4HiEH1QbCBROslzVCzYxGIaeyM4K7gcs=";
> +  cargoPatches = [ ./add-cargo-lock.patch ];

Good idea.
