From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Link to usage of pkg description instead of referring to nix-env
Date: Thu, 14 Sep 2023 14:58:51 +0000
Message-ID: <255127.rc1326091854@nixpkgs.nixlore.dev>
In-Reply-To: <255127.patch.6fe6b5a2823e@nixpkgs.nixlore.dev>
References: <255127@nixpkgs.nixlore.dev> <255127.patch.6fe6b5a2823e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255127#discussion_r1326091854
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -24,7 +24,7 @@ It is expected that each meta-attribute is one of the following:
>  
>  ### `description` {#var-meta-description}
>  
> -A short (one-line) description of the package. This is shown by `nix-env -q --description` and also on the Nixpkgs release pages.
> +A short (one-line) description of the package. This is displayed on the [NixOS search page](https://search.nixos.org/packages?show=hello) as well as the Nixpkgs release pages.

```suggestion
A short (one-line) description of the package.
This is displayed on [search.nixos.org](https://search.nixos.org/packages).
```
