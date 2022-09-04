From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: 0.11.3 -> 0.12.0 and rework packaging
Date: Sun, 04 Sep 2022 10:03:39 +0000
Message-ID: <183261.rc962285918@nixpkgs.nixlore.dev>
In-Reply-To: <183261.patch.cb46b008b626@nixpkgs.nixlore.dev>
References: <183261@nixpkgs.nixlore.dev> <183261.patch.cb46b008b626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183261#discussion_r962285918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptg/default.nix b/pkgs/development/python-modules/cryptg/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = with rustPlatform;[
> +    setuptools-rust
> +    cargoSetupHook
> +    rust.rustc
> +    rust.cargo
> +  ];
> +

```suggestion

  # has no tests
  doCheck = false;

```
