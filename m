From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 4.8.0 -> 5.15.0
Date: Fri, 01 Sep 2023 14:46:39 +0000
Message-ID: <252772.rc1313134583@nixpkgs.nixlore.dev>
In-Reply-To: <252772.patch.e23576ca09d2@nixpkgs.nixlore.dev>
References: <252772@nixpkgs.nixlore.dev> <252772.patch.e23576ca09d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252772#discussion_r1313134583
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gcs/default.nix b/pkgs/games/gcs/default.nix
> @@ -1,78 +1,65 @@
> [...]
> +    jbig2dec
> +    libjpeg_turbo
> +    gumbo
> +    mupdf.dev
> +  ];
> +  vendorHash = "sha256-nQE7o/jazB6huUlU3UPjUNMh/sXEr0/jzhBDKdnByn8=";
> +  # for some reason the preBuild runs both for the fetching derivation and the normal derivation
> +  preBuild = ''

```suggestion

  vendorHash = "sha256-nQE7o/jazB6huUlU3UPjUNMh/sXEr0/jzhBDKdnByn8=";
  
  # for some reason the preBuild runs both for the fetching derivation and the normal derivation 
  preBuild = ''
```
