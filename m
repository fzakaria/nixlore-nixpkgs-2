From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Fri, 05 Nov 2021 14:26:07 +0000
Message-ID: <121083.rc743707488@nixpkgs.nixlore.dev>
In-Reply-To: <121083.patch.a8a32e9d7a32@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev> <121083.patch.a8a32e9d7a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#discussion_r743707488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5760,6 +5760,10 @@ with pkgs;
>      guiSupport = stdenv.isDarwin;
>      pinentry = if stdenv.isDarwin then pinentry_mac else pinentry-gtk2;
>    };
> +  gnupg23 = callPackage ../tools/security/gnupg/23.nix {
> +    guiSupport = stdenv.isDarwin;

```suggestion
```
I think we should move that into inputs.
