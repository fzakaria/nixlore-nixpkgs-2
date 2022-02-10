From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Thu, 10 Feb 2022 05:12:50 +0000
Message-ID: <158613.rc803306966@nixpkgs.nixlore.dev>
In-Reply-To: <158613.rc803280639@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev> <158613.rc803280639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#discussion_r803306966
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,23 +1,39 @@
> [...]
> +, zlib
> +, zstd
>  , openssl
>  }:
>  
>  with lib;
>  
>  let

What would that assert look like? Do you have any pointers/references to things I could look at?
