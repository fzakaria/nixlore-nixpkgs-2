From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use lua derivation if it exists
Date: Sat, 18 Jun 2022 19:32:43 +0000
Message-ID: <178180.rc901008585@nixpkgs.nixlore.dev>
In-Reply-To: <178180.patch.eff864d58067@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev> <178180.patch.eff864d58067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180#discussion_r901008585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
> @@ -9,23 +12,11 @@ let
> [...]
> -          vimGenDocHook
> -          vimCommandCheckHook
> -        ];
> -        passthru = (oldAttrs.passthru or {}) // {
> -          vimPlugin = true;
> -        };
> -      });
>    };

```suggestion
```
