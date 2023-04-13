From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Thu, 13 Apr 2023 13:29:26 +0000
Message-ID: <224814.rc1165524779@nixpkgs.nixlore.dev>
In-Reply-To: <224814.patch.80d04027c6d0@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev> <224814.patch.80d04027c6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#discussion_r1165524779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -1,33 +1,51 @@
> [...]
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "cargo-test-macro-0.1.0" = "sha256-XvTKAbP/r1BthpEM84CYZ2yfJczxqzscGkN4JXLgvfA=";
> +    };
> +  };
> +
> +  nativeCheckInputs = [cacert];

```suggestion
  nativeCheckInputs = [ cacert ];
```
