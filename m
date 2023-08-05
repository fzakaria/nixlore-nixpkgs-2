From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nim2: init 2.0.0
Date: Sat, 05 Aug 2023 09:48:45 +0000
Message-ID: <246800.rc1285010947@nixpkgs.nixlore.dev>
In-Reply-To: <246800.patch.30740d02fc0a@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev> <246800.patch.30740d02fc0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800#discussion_r1285010947
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/chroma/default.nix b/pkgs/development/nim-packages/chroma/default.nix
> @@ -1,7 +1,18 @@
> [...]
> -  hash = "sha256-6lNHpO2aMorgkaPfo6kRcOs9r5R6T/kislVmkeoulw8=";
> -}
> +  version = "0.2.7";
> +  src = fetchFromGitHub {
> +    owner = "treeform";
> +    repo = "chroma";
> +    rev = final.version;
> +    hash = "sha256-EYLzpzmNUwEOEndAwnUXCqpIUMmpinpiZq+P6zO0Kk8=";

```
error: hash mismatch in fixed-output derivation '/nix/store/1zcfjqi9banhc2hrygvvx5560h3hm629-source.drv':
         specified: sha256-EYLzpzmNUwEOEndAwnUXCqpIUMmpinpiZq+P6zO0Kk8=
            got:    sha256-QSl8n60HO56kJ4BKKe/FjUC/cRNxqL2L56FqPwhmJl4=
```
