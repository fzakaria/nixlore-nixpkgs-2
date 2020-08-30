From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vanity-hash: init at 2020-02-26
Date: Sun, 30 Aug 2020 09:02:26 +0000
Message-ID: <95717.rc479743188@nixpkgs.nixlore.dev>
In-Reply-To: <95717.patch.c004bcab9ca4@nixpkgs.nixlore.dev>
References: <95717@nixpkgs.nixlore.dev> <95717.patch.c004bcab9ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95717#discussion_r479743188
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -230,6 +230,7 @@ let
>    top-git = callPackage ./topgit { };
>  
>    transcrypt = callPackage ./transcrypt { };
> +  git-vanity-hash = callPackage ./git-vanity-hash { };

```suggestion

  git-vanity-hash = callPackage ./git-vanity-hash { };
```
