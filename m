From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: Add infrastructure for native-comp
Date: Thu, 23 Jul 2020 21:10:13 +0000
Message-ID: <93716.rc459729949@nixpkgs.nixlore.dev>
In-Reply-To: <93716.patch.e89082346762@nixpkgs.nixlore.dev>
References: <93716@nixpkgs.nixlore.dev> <93716.patch.e89082346762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93716#discussion_r459729949
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/generic.nix b/pkgs/build-support/emacs/generic.nix
> @@ -56,6 +56,18 @@ stdenv.mkDerivation ({
>    meta = defaultMeta // meta;
>  }
>  
> +// lib.optionalAttrs emacs.nativeComp {

```suggestion
// lib.optionalAttrs (emacs.nativeComp or false) {
```

for emacs from older nixpkgs
