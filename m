From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Sat, 05 Aug 2023 22:42:10 +0000
Message-ID: <247357.rc1285130721@nixpkgs.nixlore.dev>
In-Reply-To: <247357.patch.2160abc3eddb@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev> <247357.patch.2160abc3eddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#discussion_r1285130721
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -36,52 +37,66 @@ let
> [...]
> +      description = (mainlineMeta version).description + " - with macport patches";
> +      longDescription = (mainlineMeta version).longDescription + ''
>  
>          This release is built from Mitsuharu Yamamoto's patched source code
>          tailoired for MacOS X.
>        '';
> -      inherit (mainlineMeta) license maintainers;
> +      changelog = "https://bitbucket.org/mituharu/emacs-mac/src/${rev}/NEWS-mac"

missing `;`
```suggestion
      changelog = "https://bitbucket.org/mituharu/emacs-mac/src/${rev}/NEWS-mac";
```
