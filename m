From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `tdesktop-beta`: init at 3.6.0 & `tdesktop`: fix executable path for shortcuts
Date: Wed, 16 Mar 2022 14:02:41 +0000
Message-ID: <163705.rc828046736@nixpkgs.nixlore.dev>
In-Reply-To: <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
References: <163705@nixpkgs.nixlore.dev> <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163705#discussion_r828046736
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix
> @@ -0,0 +1,198 @@
> [...]
> +, libsysprof-capture
> +, libpsl
> +, brotli
> +, microsoft_gsl
> +, rlottie
> +, stdenv
> +, gcc10Stdenv
> +

```suggestion
  # Version-specific attributes
```
