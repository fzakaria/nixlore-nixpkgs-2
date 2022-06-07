From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_coqPackages.coq-elpi:_1.13.0_=E2=86=92_1.14.0?=
Date: Tue, 07 Jun 2022 12:10:22 +0000
Message-ID: <176696.rc891138057@nixpkgs.nixlore.dev>
In-Reply-To: <176696.patch.1fba72b799b5@nixpkgs.nixlore.dev>
References: <176696@nixpkgs.nixlore.dev> <176696.patch.1fba72b799b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176696#discussion_r891138057
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
> @@ -6,20 +6,21 @@ with builtins; with lib; let
>      { case = "8.12"; out = { version = "1.12.0"; };}
>      { case = "8.13"; out = { version = "1.13.7"; };}
>      { case = "8.14"; out = { version = "1.13.7"; };}
> -    { case = "8.15"; out = { version = "1.14.1"; };}
> +    { case = "8.15"; out = { version = "1.15.0"; };}
>    ] { version = "1.14.1"; } );

```suggestion
  ] {} );
```
so that this can be used with coq-master branches in CIs (and doesn't need to be updated each time elpi itself is updated)
