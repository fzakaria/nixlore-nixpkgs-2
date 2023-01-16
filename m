From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma-engines: add missing dependency
Date: Mon, 16 Jan 2023 15:20:09 +0000
Message-ID: <211099.rc1071358074@nixpkgs.nixlore.dev>
In-Reply-To: <211099.patch.245fd10cbe63@nixpkgs.nixlore.dev>
References: <211099@nixpkgs.nixlore.dev> <211099.patch.245fd10cbe63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211099#discussion_r1071358074
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -27,7 +29,7 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-CQFTO43/b0ymYtnAtvySrp8cOF7rRdzY8mvcYTiiUp0=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config git cargo ];

Cargo is already in nativeBuildInputs since this is a Rust package :)

```suggestion
  nativeBuildInputs = [ pkg-config git ];
```
