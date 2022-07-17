From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbangla-keyboard: init at 2.0.0
Date: Sun, 17 Jul 2022 20:59:23 +0000
Message-ID: <181871.rc922894898@nixpkgs.nixlore.dev>
In-Reply-To: <181871.patch.618e446ed1f4@nixpkgs.nixlore.dev>
References: <181871@nixpkgs.nixlore.dev> <181871.patch.618e446ed1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181871#discussion_r922894898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openbangla-keyboard/default.nix b/pkgs/applications/misc/openbangla-keyboard/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook

```suggestion
    rustPlatform.rust.cargo
    rustPlatform.rust.rustc
    rustPlatform.cargoSetupHook
```
