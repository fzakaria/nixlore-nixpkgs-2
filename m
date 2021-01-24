From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maturin: 0.8.3 -> 0.9.0
Date: Sun, 24 Jan 2021 09:13:17 +0000
Message-ID: <110095.rc563262057@nixpkgs.nixlore.dev>
In-Reply-To: <110095.patch.e645c169568b@nixpkgs.nixlore.dev>
References: <110095@nixpkgs.nixlore.dev> <110095.patch.e645c169568b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110095#discussion_r563262057
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
> @@ -60,6 +60,12 @@ rustPlatform.buildRustPackage rec {
>      numpy
>    ];
>  
> +  # Remove with the next release after 0.5.0. This change is required
> +  # for compatibility with maturin 0.9.0.

Thanks, looks good from my point of view:
- [x] tested tumpa and johnnycanencrypt
