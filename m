From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 22.11 -> 23.03
Date: Sun, 02 Apr 2023 22:49:35 +0000
Message-ID: <224397.rc1155387116@nixpkgs.nixlore.dev>
In-Reply-To: <224397.patch.64494fba185e@nixpkgs.nixlore.dev>
References: <224397@nixpkgs.nixlore.dev> <224397.patch.64494fba185e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224397#discussion_r1155387116
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -2,17 +2,25 @@
> [...]
> +  version = "23.03";
>  
>    # This release tarball includes source code for the tree-sitter grammars,
>    # which is not ordinarily part of the repository.
>    src = fetchzip {
>      url = "https://github.com/helix-editor/helix/releases/download/${version}/helix-${version}-source.tar.xz";
> -    sha256 = "sha256-En6SOyAPNPPzDGdm2XTjbGG0NQFGBVzjjoyCbdnHFao=";
> +    sha256 = "sha256-FtY2V7za3WGeUaC2t2f63CcDUEg9zAS2cGUWI0YeGwk=";

```suggestion
    hash = "sha256-FtY2V7za3WGeUaC2t2f63CcDUEg9zAS2cGUWI0YeGwk=";
```
