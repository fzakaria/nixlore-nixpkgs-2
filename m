From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Vim plugins
Date: Sun, 13 Aug 2023 14:03:40 +0000
Message-ID: <248762.rc1292796453@nixpkgs.nixlore.dev>
In-Reply-To: <248762.r1575833677@nixpkgs.nixlore.dev>
References: <248762@nixpkgs.nixlore.dev> <248762.r1575833677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762#discussion_r1292796453
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -960,6 +960,34 @@ self: super: {
> [...]
>  
> +  vim-graphical-preview = super.vim-graphical-preview.overrideAttrs (old:
> +    let
> +      vim-graphical-preview-rust = rustPlatform.buildRustPackage {
> +        pname = "vim-graphical-preview-rust";
> +        inherit (old) version src;
> +
> +        cargoHash = "sha256-cMMNur6QKp87Q28JyCH2IMLE3xDVd7Irg9HvJ2AsnZc=";

```suggestion
        cargoHash = "sha256-JrqURCfq7c9iFgSClILZTkOMHg66UhmX6Z95nCNwHqI=";
```
