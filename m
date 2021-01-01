From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: add vim_darwin package for macOS
Date: Fri, 01 Jan 2021 18:16:53 +0000
Message-ID: <108109.rc550792320@nixpkgs.nixlore.dev>
In-Reply-To: <108109.patch.44de28c95d07@nixpkgs.nixlore.dev>
References: <108109@nixpkgs.nixlore.dev> <108109.patch.44de28c95d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108109#discussion_r550792320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24695,6 +24695,20 @@ in
> [...]
> +    config = {
> +      vim = {
> +        gui = "none";
> +        darwin = true;
> +      };
> +    };
> +  }).overrideAttrs (oldAttrs: rec {
> +    pname = "vim_darwin";

```suggestion
    pname = "vim-darwin";
```
