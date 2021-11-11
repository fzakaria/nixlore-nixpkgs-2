From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lingeling: pre1_03b4860d -> pre1_708beb26, boolector: fix for aarch64-linux
Date: Thu, 11 Nov 2021 05:16:38 +0000
Message-ID: <145447.rc747208053@nixpkgs.nixlore.dev>
In-Reply-To: <145447.patch.20f8c4c3bdfb@nixpkgs.nixlore.dev>
References: <145447@nixpkgs.nixlore.dev> <145447.patch.20f8c4c3bdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145447#discussion_r747208053
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/boolector/default.nix b/pkgs/applications/science/logic/boolector/default.nix
> @@ -13,6 +13,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1smcy6yp8wvnw2brgnv5bf40v87k4v4fbdbrhi7987vja632k50z";
>    };
>  
> +  patches = [
> +    (fetchpatch {

can we add a comment as to when this should be removed
```suggestion
    # merged into master, remove after 3.2.2
    (fetchpatch {
```
