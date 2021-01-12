From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding new VSCode extensions
Date: Tue, 12 Jan 2021 17:31:57 +0000
Message-ID: <109120.rc555950529@nixpkgs.nixlore.dev>
In-Reply-To: <109120.rc555933068@nixpkgs.nixlore.dev>
References: <109120@nixpkgs.nixlore.dev> <109120.rc555933068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109120#discussion_r555950529
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -192,15 +277,20 @@ let
>        };
>  
>        jnoortheen.nix-ide = buildVscodeMarketplaceExtension {
> +        meta = with stdenv.lib; {

Thanks. Just added change in batch. After PR is accepted, I'll submit "pkgs/misc/vscode-extensions/default.nix" normalized (alphabetical order, following same standard). Haven't done so yet because I don't want to mix refactor with new extensions. I was already working on this before "treewide: with stdenv.lib; in meta -> with lib;" change happened.
