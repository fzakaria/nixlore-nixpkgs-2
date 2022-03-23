From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20211018 -> 20220223
Date: Wed, 23 Mar 2022 03:36:52 +0000
Message-ID: <165216.rc832817229@nixpkgs.nixlore.dev>
In-Reply-To: <165216.patch.a06d5deedc1b@nixpkgs.nixlore.dev>
References: <165216@nixpkgs.nixlore.dev> <165216.patch.a06d5deedc1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165216#discussion_r832817229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
> @@ -11,17 +11,18 @@
>  , optipng
>  , inkscape
>  , cinnamon
> +, fontconfig

```suggestion
, makeFontsConf
```
