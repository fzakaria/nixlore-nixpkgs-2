From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add support for pname+version to fetchzip/fetchurl
Date: Wed, 05 Oct 2022 13:54:50 +0000
Message-ID: <194425.rc987952971@nixpkgs.nixlore.dev>
In-Reply-To: <194425.rc987827815@nixpkgs.nixlore.dev>
References: <194425@nixpkgs.nixlore.dev> <194425.rc987827815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194425#discussion_r987952971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -57,6 +57,11 @@ in
>    # first element of `urls').
>    name ? ""
>  
> +  # for versioned downloads optionally take pname + version.
> +  # if name is set that is preferred

```suggestion
```
Good catch.
