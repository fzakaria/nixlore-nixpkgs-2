From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aishell: add new package
Date: Wed, 22 Feb 2023 03:04:38 +0000
Message-ID: <217609.rc1113778900@nixpkgs.nixlore.dev>
In-Reply-To: <217609.r1308452781@nixpkgs.nixlore.dev>
References: <217609@nixpkgs.nixlore.dev> <217609.r1308452781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217609#discussion_r1113778900
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aishell/default.nix b/pkgs/development/python-modules/aishell/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, python3Packages }:

```suggestion
{ lib, python3 }:
```
