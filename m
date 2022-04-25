From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.stable: Remove 2.4 to 2.7
Date: Mon, 25 Apr 2022 09:57:09 +0000
Message-ID: <169626.rc857456431@nixpkgs.nixlore.dev>
In-Reply-To: <169626.patch.24e8f55bc6d4@nixpkgs.nixlore.dev>
References: <169626@nixpkgs.nixlore.dev> <169626.patch.24e8f55bc6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169626#discussion_r857456431
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -46,55 +46,10 @@ in lib.makeExtensible (self: {
>      };
>    }).override { boehmgc = boehmgc-nix_2_3; };
>  
> -  nix_2_4 = common {
> -    version = "2.4";
> -    sha256 = "sha256-op48CCDgLHK0qV1Batz4Ln5FqBiRjlE6qHTiZgt3b6k=";
> -    # https://github.com/NixOS/nix/pull/5537
> -    patches = [ ./patches/install-nlohmann_json-headers.patch ];

I can't find any further reference to this patch, so I guess it can be deleted as well?
