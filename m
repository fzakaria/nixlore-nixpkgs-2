From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-catwalk: init at 0.4.0
Date: Wed, 26 Jul 2023 05:49:51 +0000
Message-ID: <245476.rc1274405919@nixpkgs.nixlore.dev>
In-Reply-To: <245476.r1546871608@nixpkgs.nixlore.dev>
References: <245476@nixpkgs.nixlore.dev> <245476.r1546871608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245476#discussion_r1274405919
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catppuccin-catwalk/default.nix b/pkgs/development/python-modules/catppuccin-catwalk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "catppuccin-catwalk";
> +  version = "0.4.0";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "catppuccin_catwalk";
> +    sha256 = "sha256-5TAw5H3soxe9vLhfj1qs8uMr4ybrHlCj4zdsMzvPo6s=";

```suggestion
    hash = "sha256-5TAw5H3soxe9vLhfj1qs8uMr4ybrHlCj4zdsMzvPo6s=";
```
We should use SRI hash.
https://nixos.org/manual/nixpkgs/stable/#fetchurl
