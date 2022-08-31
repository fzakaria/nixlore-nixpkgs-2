From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPackages/yescapsquit.vim: init at 0.1
Date: Wed, 31 Aug 2022 21:00:51 +0000
Message-ID: <181508.rc960022284@nixpkgs.nixlore.dev>
In-Reply-To: <181508.patch.0e27fabbb94c@nixpkgs.nixlore.dev>
References: <181508@nixpkgs.nixlore.dev> <181508.patch.0e27fabbb94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181508#discussion_r960022284
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -207,6 +207,18 @@ final: prev:
> [...]
>  
> +  yescapsquit = buildVimPluginFrom2Nix {
> +    pname = "yescapsquit.vim";
> +    version = "0.1";
> +    src = fetchFromGitHub {
> +      owner = "lucasew";
> +      repo = "yescapsquit.vim";
> +      rev = "0.1";

```suggestion
      rev = version;
```
