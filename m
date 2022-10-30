From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Sun, 30 Oct 2022 13:27:51 +0000
Message-ID: <194232.rc1008856608@nixpkgs.nixlore.dev>
In-Reply-To: <194232.patch.969a4732ff03@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.patch.969a4732ff03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1008856608
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/default.nix b/pkgs/applications/office/scribus/default.nix
> @@ -63,6 +63,11 @@ mkDerivation rec {
>        url = "https://github.com/scribusproject/scribus/commit/f2237b8f0b5cf7690e864a22ef7a63a6d769fa36.patch";
>        sha256 = "FXpLoX/a2Jy3GcfzrUUyVUfEAp5wAy2UfzfVA5lhwJw=";
>      })
> +    # For Poppler 22.05

```suggestion
    # For Poppler 22.09
```
