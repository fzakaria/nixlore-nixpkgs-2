From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: 3.3.0 -> 4.1.0
Date: Mon, 14 Jun 2021 12:07:27 +0000
Message-ID: <126799.rc650887648@nixpkgs.nixlore.dev>
In-Reply-To: <126799.patch.7bee527fcef8@nixpkgs.nixlore.dev>
References: <126799@nixpkgs.nixlore.dev> <126799.patch.7bee527fcef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126799#discussion_r650887648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
> @@ -1,12 +1,12 @@
> [...]
>    pname = "newlib";
> -  inherit version;
> +  version = "4.1.0";
> +
>    src = fetchurl {
>      url = "ftp://sourceware.org/pub/newlib/newlib-${version}.tar.gz";
> -    sha256 = "0ricyx792ig2cb2x31b653yb7w7f7mf2111dv5h96lfzmqz9xpaq";
> +    sha256 = "0m01sjjyj0ib7bwlcrvmk1qkkgd66zf1dhbw716j490kymrf75pj";

```suggestion
    sha256 = "sha256-qfzZ3aVYYn0ZcZgKcLdB13B+eweDebLSBA3HTqdPdv0=";
```
