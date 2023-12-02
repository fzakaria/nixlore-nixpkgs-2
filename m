From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.accounts-qml-module: init at 0.7-unstable-2022-10-28
Date: Sat, 02 Dec 2023 12:45:55 +0000
Message-ID: <260897.rc1412795116@nixpkgs.nixlore.dev>
In-Reply-To: <260897.patch.ff0d76d7e95d@nixpkgs.nixlore.dev>
References: <260897@nixpkgs.nixlore.dev> <260897.patch.ff0d76d7e95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260897#discussion_r1412795116
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accounts-qml-module/default.nix b/pkgs/development/libraries/accounts-qml-module/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +, qtdeclarative
> +, signond
> +, xvfb-run
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "accounts-qml-module";
> +  version = "unstable-2022-10-12";

```suggestion
  version = "0.7-unstable-2022-10-12";
```
