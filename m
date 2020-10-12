From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foot: 1.4.4 -> 1.5.1
Date: Mon, 12 Oct 2020 16:44:25 +0000
Message-ID: <100345.rc503414804@nixpkgs.nixlore.dev>
In-Reply-To: <100345.patch.e1678bf1b635@nixpkgs.nixlore.dev>
References: <100345@nixpkgs.nixlore.dev> <100345.patch.e1678bf1b635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100345#discussion_r503414804
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
> @@ -5,12 +5,12 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "foot";
> -  version = "1.4.4";
> +  version = "1.5.1";
>  
>    src = fetchgit {
>      url = "https://codeberg.org/dnkl/foot.git";
>      rev = "${version}";

Can be simplified:

```suggestion
    rev = version;
```
