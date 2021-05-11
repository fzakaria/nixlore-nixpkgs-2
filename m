From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Quick patches
Date: Tue, 11 May 2021 15:24:00 +0000
Message-ID: <122578.rc630279918@nixpkgs.nixlore.dev>
In-Reply-To: <122578.patch.12d5b760ae51@nixpkgs.nixlore.dev>
References: <122578@nixpkgs.nixlore.dev> <122578.patch.12d5b760ae51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122578#discussion_r630279918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/skribilo/default.nix b/pkgs/tools/typesetting/skribilo/default.nix
> @@ -1,48 +1,62 @@
> [...]
> -, ghostscript
> +, makeWrapper
> +, pkg-config
> +, ploticus
>  , transfig
>  , enableEmacs ? false, emacs ? null
>  , enableLout ? true, lout ? null
>  , enableTex ? true, tex ? null

```suggestion
, enableEmacs ? false, emacs
, enableLout ? true, lout
, enableTex ? true, tex
```
