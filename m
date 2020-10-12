From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foot: 1.4.4 -> 1.5.1
Date: Mon, 12 Oct 2020 16:46:08 +0000
Message-ID: <100345.rc503415638@nixpkgs.nixlore.dev>
In-Reply-To: <100345.patch.99a6e1392910@nixpkgs.nixlore.dev>
References: <100345@nixpkgs.nixlore.dev> <100345.patch.99a6e1392910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100345#discussion_r503415638
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fcft/default.nix b/pkgs/development/libraries/fcft/default.nix
> @@ -1,18 +1,18 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "fcft";
> -  version = "2.2.6";
> +  version = "2.3.1";
>  
>    src = fetchgit {
>      url = "https://codeberg.org/dnkl/fcft.git";
>      rev = "${version}";

```suggestion
    rev = version;
```
