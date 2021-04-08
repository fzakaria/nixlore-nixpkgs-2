From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust-analyzer: 2021-03-22 -> 2021-04-05
Date: Thu, 08 Apr 2021 18:44:23 +0000
Message-ID: <118833.rc609997915@nixpkgs.nixlore.dev>
In-Reply-To: <118833.patch.501284ea42d9@nixpkgs.nixlore.dev>
References: <118833@nixpkgs.nixlore.dev> <118833.patch.501284ea42d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118833#discussion_r609997915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
> @@ -17,6 +17,24 @@ rustPlatform.buildRustPackage {
> [...]
> +      url = "https://github.com/rust-analyzer/rust-analyzer/commit/bc5c86543b1bf384555471415dee770888a1781d.patch";
> +      sha256 = "sha256-IfPe8dx2UQO+zMZ8u3qzVqDeyfcMhq46ZKEMQvDCzXA=";
> +    })
> +    (fetchpatch { # Use arrayvec 0.6
> +      url = "https://github.com/rust-analyzer/rust-analyzer/commit/9787bddac577a6aa24388fb91286474a7a8cf0bc.patch";
> +      sha256 = "sha256-pypbzMNJ8ywUp4pA+UQ3dsqrg2tVf0bNt4CE22w7aVk=";
> +    })
> +  ];

Those patches are already included in 2021-04-05. Do I miss something?
