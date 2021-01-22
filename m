From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Fri, 22 Jan 2021 17:59:51 +0000
Message-ID: <110512.rc562807303@nixpkgs.nixlore.dev>
In-Reply-To: <110512.patch.688ebdc77dcc@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.patch.688ebdc77dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r562807303
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/standard-library/default.nix b/pkgs/development/libraries/agda/standard-library/default.nix
> @@ -14,6 +14,9 @@ mkDerivation rec {
>    nativeBuildInputs = [ (ghcWithPackages (self : [ self.filemanip ])) ];
>    preConfigure = ''
>      runhaskell GenerateEverything.hs
> +    # We will only build/consider Everthing.agda, in particular we don't want Everything*.agda

```suggestion
    # We will only build/consider Everything.agda, in particular we don't want Everything*.agda
```
