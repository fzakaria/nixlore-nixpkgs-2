From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add documentation on how to create cargo.lock patches
Date: Fri, 05 Jun 2020 07:30:35 +0000
Message-ID: <89523.rc435739204@nixpkgs.nixlore.dev>
In-Reply-To: <89523.patch.f0396574ab32@nixpkgs.nixlore.dev>
References: <89523@nixpkgs.nixlore.dev> <89523.patch.f0396574ab32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89523#discussion_r435739204
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -75,6 +75,23 @@ pkgs.rustPlatform.buildRustPackage {
>  }
>  ```
>  
> +### Building a crate without a Cargo.lock or an out-of-date one
> +
> +To reproducible get all dependencies we need a `Cargo.lock` in the source code. The same trick can be also used if the Cargo.lock was out of date

"To reproducibly"...
