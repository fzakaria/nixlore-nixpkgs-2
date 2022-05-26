From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-louvain: fix test karate
Date: Thu, 26 May 2022 22:30:29 +0000
Message-ID: <174784.rc883129302@nixpkgs.nixlore.dev>
In-Reply-To: <174784.rc883114738@nixpkgs.nixlore.dev>
References: <174784@nixpkgs.nixlore.dev> <174784.rc883114738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174784#discussion_r883129302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-louvain/default.nix b/pkgs/development/python-modules/python-louvain/default.nix
> @@ -13,10 +16,19 @@ buildPythonPackage rec {
>      sha256 = "sha256-t7ot9QAv0o0+54mklTK6rRH+ZI5PIRfPB5jnUgodpWs=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/taynaud/python-louvain/pull/95/commits/c95d767e72f580cb15319fe08d72d87c9976640b.patch";

```suggestion
      # fix karake tests
      url = "https://github.com/taynaud/python-louvain/pull/95/commits/c95d767e72f580cb15319fe08d72d87c9976640b.patch";
```
