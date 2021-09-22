From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] document `cargoLock.lockFileContents`
Date: Wed, 22 Sep 2021 10:59:29 +0000
Message-ID: <138801.rc713827155@nixpkgs.nixlore.dev>
In-Reply-To: <138801.patch.02e3cd013038@nixpkgs.nixlore.dev>
References: <138801@nixpkgs.nixlore.dev> <138801.patch.02e3cd013038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138801#discussion_r713827155
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -116,22 +116,44 @@ is updated after every change to `Cargo.lock`. Therefore,
>  a `Cargo.lock` file using the `cargoLock` argument. For example:
>  
>  ```nix
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage {

`rec` is not needed here and could confuse the reader. Not really related but let's keep this snippet and the new, very similar one below in sync.
