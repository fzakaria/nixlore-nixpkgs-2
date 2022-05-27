From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlog: fixes CVE-2021-43521
Date: Fri, 27 May 2022 15:48:18 +0000
Message-ID: <174933.rc883737990@nixpkgs.nixlore.dev>
In-Reply-To: <174933.patch.a0a5f90ef209@nixpkgs.nixlore.dev>
References: <174933@nixpkgs.nixlore.dev> <174933.patch.a0a5f90ef209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174933#discussion_r883737990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlog/default.nix b/pkgs/development/libraries/zlog/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "10hzifgpml7jm43y6v8c8q0cr9ziyx9qxznafxyw6glhnlqnb7pb";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "CVE-2021-43521.patch";
> +      url = "https://github.com/HardySimpson/zlog/pull/209/commits/70fb762152e56b65e05e09f35a8ded1f01c017c7.patch";

```suggestion
      url = "https://github.com/HardySimpson/zlog/commit/a5be8b3a8ddc498de4ad041757285136a55d97e3.patch";
```
