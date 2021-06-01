From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add himalaya Vim plugin
Date: Tue, 01 Jun 2021 14:37:39 +0000
Message-ID: <124512.rc643164227@nixpkgs.nixlore.dev>
In-Reply-To: <124512.patch.2d87e241970f@nixpkgs.nixlore.dev>
References: <124512@nixpkgs.nixlore.dev> <124512.patch.2d87e241970f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124512#discussion_r643164227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -286,6 +287,23 @@ self: super: {
>      };
>    });
>  
> +  himalaya-vim = buildVimPluginFrom2Nix {
> +    inherit (himalaya) src version;
> +    pname = "himalaya-vim";

```suggestion
    pname = "himalaya-vim";
    inherit (himalaya) src version;
```
