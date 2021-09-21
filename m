From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] document `cargoLock.lockFileContents`
Date: Tue, 21 Sep 2021 11:56:35 +0000
Message-ID: <138801.rc712965660@nixpkgs.nixlore.dev>
In-Reply-To: <138801.patch.02e3cd013038@nixpkgs.nixlore.dev>
References: <138801@nixpkgs.nixlore.dev> <138801.patch.02e3cd013038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138801#discussion_r712965660
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -122,16 +122,38 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;
> -  }
> +  };

Not related but also not worth another PR
