From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixed the broken path in apx
Date: Sat, 18 Feb 2023 20:32:12 +0000
Message-ID: <216407.rc1111107898@nixpkgs.nixlore.dev>
In-Reply-To: <216407.patch.1ebb2c4425b5@nixpkgs.nixlore.dev>
References: <216407@nixpkgs.nixlore.dev> <216407.patch.1ebb2c4425b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216407#discussion_r1111107898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
> @@ -26,6 +26,9 @@ buildGoModule rec {
>      makeWrapper
>      installShellFiles
>    ];
> +  patchPhase = ''

```suggestion
  ];

  postPatch = ''
```
