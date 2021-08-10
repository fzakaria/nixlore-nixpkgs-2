From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymupdf: add patches for nix
Date: Tue, 10 Aug 2021 12:39:45 +0000
Message-ID: <133211.rc685977061@nixpkgs.nixlore.dev>
In-Reply-To: <133211.patch.6856e6ecee7e@nixpkgs.nixlore.dev>
References: <133211@nixpkgs.nixlore.dev> <133211.patch.6856e6ecee7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133211#discussion_r685977061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
> @@ -1,28 +1,53 @@
> [...]
> +    # Should be removed next pyMuPDF release.
> +    (fetchpatch {
> +      url = "https://github.com/pymupdf/PyMuPDF/commit/d9b2d42019e5705a1c6621ea0cdfa26da1ce9ad5.patch";
> +      sha256 = "fc3f6ad88c8f3933ed9ab9d4db9ebec8bc30ed5113f6ca9d72080b56dfa52ad6";
> +    })
> +  ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
