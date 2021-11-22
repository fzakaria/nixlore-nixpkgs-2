From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.teck-programmer: fix build
Date: Mon, 22 Nov 2021 14:34:49 +0000
Message-ID: <146166.rc754335194@nixpkgs.nixlore.dev>
In-Reply-To: <146166.patch.7be91b05bb9b@nixpkgs.nixlore.dev>
References: <146166@nixpkgs.nixlore.dev> <146166.patch.7be91b05bb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146166#discussion_r754335194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -374,6 +374,7 @@ let
>      };
>  
>      teck-programmer = super.teck-programmer.override {
> +      nativeBuildInputs = [ super.node-gyp-build ];

```suggestion
      nativeBuildInputs = [ self.node-gyp-build ];
```
