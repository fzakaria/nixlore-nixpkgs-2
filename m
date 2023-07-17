From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update slither-analyzier & crytic-compiler & echidna
Date: Mon, 17 Jul 2023 21:31:26 +0000
Message-ID: <230067.rc1265923417@nixpkgs.nixlore.dev>
In-Reply-To: <230067.patch.d20ff6f76423@nixpkgs.nixlore.dev>
References: <230067@nixpkgs.nixlore.dev> <230067.patch.d20ff6f76423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230067#discussion_r1265923417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -1,38 +1,60 @@
> [...]
> +  version = "2.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "crytic";
>      repo = "echidna";
> -    rev = "v${version}";
> -    sha256 = "sha256-8bChe+qA4DowfuwsR5wLckb56fXi102g8vL2gAH/kYE=";
> +    rev = "v2.2.0";

```suggestion
    rev = "v${version}";
```
