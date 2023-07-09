From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 12:17:33 +0000
Message-ID: <242135.rc1257472467@nixpkgs.nixlore.dev>
In-Reply-To: <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257472467
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -79,6 +80,9 @@ let
>  
>          ${testDriver}/bin/generate-driver-symbols
>          ${lib.optionalString (!config.skipLint) ''
> +          echo "Linting test script (enable/disable: config.skipLint)"
> +          echo "See https://nixos.org/manual/nixos/stable/#sec-test-options-reference"

```suggestion
          echo "See https://nixos.org/manual/nixos/stable/#test-opt-skipLint"
```
