From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-mktiupgrade: init at 1.1.6
Date: Wed, 14 Oct 2020 13:55:58 +0000
Message-ID: <99374.rc504698423@nixpkgs.nixlore.dev>
In-Reply-To: <99374.patch.f8ca1bebdf8d@nixpkgs.nixlore.dev>
References: <99374@nixpkgs.nixlore.dev> <99374.patch.f8ca1bebdf8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99374#discussion_r504698423
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9357,6 +9357,8 @@ in
>  
>    knightos-patchrom = callPackage ../development/tools/knightos/patchrom { };
>  
> +  knightos-mktiupgrade = callPackage ../development/tools/knightos/mktiupgrade { };

```suggestion
  knightos-mktiupgrade = callPackage ../development/tools/knightos/mktiupgrade {
    asciidoc = asciidoc-full;
  };
```
