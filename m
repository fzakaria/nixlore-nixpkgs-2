From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo pretty test
Date: Thu, 28 Sep 2023 12:42:33 +0000
Message-ID: <257512.rc1340089815@nixpkgs.nixlore.dev>
In-Reply-To: <257512.patch.133f8ceabde8@nixpkgs.nixlore.dev>
References: <257512@nixpkgs.nixlore.dev> <257512.patch.133f8ceabde8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257512#discussion_r1340089815
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pretty-test/default.nix b/pkgs/development/tools/rust/cargo-pretty-test/default.nix
> @@ -0,0 +1,21 @@
> +{lib, fetchgit, stdenv, fetchFromGitHub, rustPlatform}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-pretty-test";
> +  version = "v0.2.3";

This is a tiny thing but:
```suggestion
  version = "0.2.3";
```

See [here](https://github.com/NixOS/nixpkgs/pull/256548#discussion_r1336761932) for source. I couldn't find a reference in the documentation.
