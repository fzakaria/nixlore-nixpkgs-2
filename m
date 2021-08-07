From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mit-scheme: 10.1.10 -> 11.2
Date: Sat, 07 Aug 2021 17:32:58 +0000
Message-ID: <133017.rc684658459@nixpkgs.nixlore.dev>
In-Reply-To: <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
References: <133017@nixpkgs.nixlore.dev> <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133017#discussion_r684658459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11920,14 +11920,11 @@ in
>    mint = callPackage ../development/compilers/mint { };
>  
>    mitscheme = callPackage ../development/compilers/mit-scheme {
> -    texLive = texlive.combine { inherit (texlive) scheme-small; };
> -    texinfo = texinfo5;
> +    texLive = texlive.combine { inherit (texlive) scheme-small epsf texinfo; };
>      xlibsWrapper = null;

```suggestion
```
