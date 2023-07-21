From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gen-license: init at 0.1.2
Date: Fri, 21 Jul 2023 02:40:10 +0000
Message-ID: <244600.rc1270172365@nixpkgs.nixlore.dev>
In-Reply-To: <244600.patch.1242a9d55eae@nixpkgs.nixlore.dev>
References: <244600@nixpkgs.nixlore.dev> <244600.patch.1242a9d55eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244600#discussion_r1270172365
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gen-license/default.nix b/pkgs/development/tools/gen-license/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenv
> +, rustPlatform
> +, fetchCrate
> +, darwin
> +, libiconv
> +, pkg-config
> +}:

```suggestion
{ lib
, stdenv
, rustPlatform
, fetchCrate
, Security
}:
```
