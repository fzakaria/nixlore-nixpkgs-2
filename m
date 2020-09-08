From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [docs/rust]: Fix typo
Date: Tue, 08 Sep 2020 21:32:30 +0000
Message-ID: <97461.rc485207920@nixpkgs.nixlore.dev>
In-Reply-To: <97461.patch.0cad09a68a69@nixpkgs.nixlore.dev>
References: <97461@nixpkgs.nixlore.dev> <97461.patch.0cad09a68a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97461#discussion_r485207920
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -50,7 +50,7 @@ rustPlatform.buildRustPackage rec {
>  `buildRustPackage` requires a `cargoSha256` attribute which is computed over
>  all crate sources of this package. Currently it is obtained by inserting a
>  fake checksum into the expression and building the package once. The correct
> -checksum can be then take from the failed build.
> +checksum can be then taken from the failed build.

```suggestion
checksum can then be taken from the failed build.
```
