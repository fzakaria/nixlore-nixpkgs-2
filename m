From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `tdesktop-beta`: init at 3.6.0 & `tdesktop`: fix executable path for shortcuts
Date: Tue, 15 Mar 2022 12:52:00 +0000
Message-ID: <163705.rc826936476@nixpkgs.nixlore.dev>
In-Reply-To: <163705.patch.a84e9a794d8e@nixpkgs.nixlore.dev>
References: <163705@nixpkgs.nixlore.dev> <163705.patch.a84e9a794d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163705#discussion_r826936476
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -50,6 +50,7 @@
>  , rlottie
>  , stdenv
>  , gcc10Stdenv
> +, useStable? true

```suggestion
, useStable ? true
```
