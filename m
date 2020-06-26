From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Fri, 26 Jun 2020 05:49:39 +0000
Message-ID: <91460.rc445980074@nixpkgs.nixlore.dev>
In-Reply-To: <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev> <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#discussion_r445980074
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diskonaut/default.nix b/pkgs/tools/misc/diskonaut/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "turn-off-parallelism-when-in-test-mode";
> +      url = https://patch-diff.githubusercontent.com/raw/imsnif/diskonaut/pull/43.patch;
> +      sha256 = "1gpsh3lkjh50pbb5yb2j1hl4hqr3q2g7dc6vjn7w7ic700nrlakv";
> +    })
> +  ];

```suggestion
```

With tests disabled this can go.
