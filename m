From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove various packages from nativeBuildInputs
Date: Sun, 03 Apr 2022 21:13:08 +0000
Message-ID: <166605.rc841278126@nixpkgs.nixlore.dev>
In-Reply-To: <166605@nixpkgs.nixlore.dev>
References: <166605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166605#discussion_r841278126
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    # perl is used for testing go vet
> -  nativeBuildInputs = [ perl which pkg-config patch procps ];
> +  nativeBuildInputs = [ perl which pkg-config procps ];

```diff
diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
index 69537dc899e..2adfcd34f1e 100644
--- a/pkgs/development/compilers/go/1.17.nix
+++ b/pkgs/development/compilers/go/1.17.nix
@@ -7,7 +7,6 @@
 , perl
 , which
 , pkg-config
-, patch
 , procps
 , pcre
 , cacert
```
Same should be done for all of the `go` derivations.
