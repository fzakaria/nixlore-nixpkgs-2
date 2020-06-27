From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_treewide:_add_warning_comment_to_=E2=80=9Cboot?= =?utf-8?q?=E2=80=9D_packages_=E2=80=A6?=
Date: Sat, 27 Jun 2020 01:55:19 +0000
Message-ID: <91636.rc446470232@nixpkgs.nixlore.dev>
In-Reply-To: <91636.patch.752d4f38f173@nixpkgs.nixlore.dev>
References: <91636@nixpkgs.nixlore.dev> <91636.patch.752d4f38f173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91636#discussion_r446470232
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/attr/default.nix b/pkgs/development/libraries/attr/default.nix
> @@ -14,10 +19,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      # fix fakechroot: https://github.com/dex4er/fakechroot/issues/57
> -    (fetchurl {
> -      url = "https://git.savannah.nongnu.org/cgit/attr.git/patch/?id=14adc898a36948267bfe5c63b399996879e94c98";
> -      sha256 = "0gja54fz79a9ma6b4mprnjxq77l5yg2z9xknlwhmkcrfnam02qxp";
> -    })
> +    ./syscall.patch

```suggestion
    # https://git.savannah.nongnu.org/cgit/attr.git/commit/?id=14adc898a36948267bfe5c63b399996879e94c98
    ./syscall.patch
```
