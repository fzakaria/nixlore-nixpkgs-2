From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-mode: init at 2023-02-04
Date: Tue, 30 May 2023 08:13:30 +0000
Message-ID: <228942.rc1209891310@nixpkgs.nixlore.dev>
In-Reply-To: <228942.patch.e66ff4e6a836@nixpkgs.nixlore.dev>
References: <228942@nixpkgs.nixlore.dev> <228942.patch.e66ff4e6a836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228942#discussion_r1209891310
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -13,6 +13,8 @@ in
>  
>    agda2-mode = callPackage ./manual-packages/agda2-mode { };
>  
> +  beancount-mode = callPackage ./manual-packages/beancount-mode {};

```suggestion
  beancount = callPackage ./manual-packages/beancount {};
```

Since this package has `(provide 'beancount)`, by convention, it should be named `beancount`.
