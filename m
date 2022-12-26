From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openafs:_1.8.8.1_=E2=86=92_1.8.9?=
Date: Mon, 26 Dec 2022 21:17:23 +0000
Message-ID: <206653.rc1057346316@nixpkgs.nixlore.dev>
In-Reply-To: <206653.patch.c361b8af775a@nixpkgs.nixlore.dev>
References: <206653@nixpkgs.nixlore.dev> <206653.patch.c361b8af775a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206653#discussion_r1057346316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
> @@ -37,63 +37,7 @@ stdenv.mkDerivation {
> [...]
> -    })
> -    # Linux-5.18: replace readpages with readahead
> -    (fetchBase64Patch {
> -      url = "https://gerrit.openafs.org/changes/14953/revisions/0497b0cd7bffb6335ab9bcbf5a1310b8c6a4b299/patch";
> -      hash = "sha256-a5pd+CHHPr1mGxsF7tSlaBqoiKw2IGr1mJ7EaDHDJSw=";
> -    })
> -  ];
> +  patches = [ ];

```suggestion
```
