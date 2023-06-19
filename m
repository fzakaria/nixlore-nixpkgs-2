From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crunchy-cli: init at 3.0.0-dev.10
Date: Mon, 19 Jun 2023 20:07:55 +0000
Message-ID: <225502.rc1234436481@nixpkgs.nixlore.dev>
In-Reply-To: <225502.patch.9420326db0b7@nixpkgs.nixlore.dev>
References: <225502@nixpkgs.nixlore.dev> <225502.patch.9420326db0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225502#discussion_r1234436481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/crunchy-cli/default.nix b/pkgs/applications/video/crunchy-cli/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    xcbuild
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.Security

```suggestion
    darwin.apple_sdk.frameworks.Security
```
