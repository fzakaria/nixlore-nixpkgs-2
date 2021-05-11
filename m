From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2021-04-19 -> 2021-05-10
Date: Tue, 11 May 2021 14:39:20 +0000
Message-ID: <122474.rc630232983@nixpkgs.nixlore.dev>
In-Reply-To: <122474.rc629723084@nixpkgs.nixlore.dev>
References: <122474@nixpkgs.nixlore.dev> <122474.rc629723084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122474#discussion_r630232983
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -1,21 +1,36 @@
> [...]
>      owner = "rust-analyzer";
>      repo = "rust-analyzer";
>      rev = version;
> -    sha256 = "sha256-W/cUwZEvlUXzqQ/futeNFwDWR/cTL/RLZaW2srIs83Q=";
> +    sha256 = "sha256-oz6FqRMEUUTS4X2XhpWjp2JIgl1A6wQv2OU8auwUoVM=";
>    };
>  
> +  patchFlags = [ "-Rp1" ];

Fixed.
