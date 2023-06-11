From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Elisp updates
Date: Sun, 11 Jun 2023 15:02:13 +0000
Message-ID: <237125.rc1225836855@nixpkgs.nixlore.dev>
In-Reply-To: <237125.patch.e7f1412413d5@nixpkgs.nixlore.dev>
References: <237125@nixpkgs.nixlore.dev> <237125.patch.e7f1412413d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237125#discussion_r1225836855
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
> @@ -30,14 +30,17 @@ test_packageset(){
> [...]
>  test_packageset "nongnuPackages"
>  test_packageset "elpaPackages"
> +test_packageset "elpaDevelPackages"
>  test_packageset "melpaStablePackages"
>  test_packageset "melpaPackages"
>  
>  commit_change "elpa-packages" "elpa-generated.nix"
> +commit_change "elpa-packages" "elpa-devel-generated.nix"

```suggestion
commit_change "elpa-devel-packages" "elpa-devel-generated.nix"
```

I do not think this should be `elpa-packages`.
