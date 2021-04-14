From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 03:01:30 +0000
Message-ID: <117881.rc612903988@nixpkgs.nixlore.dev>
In-Reply-To: <117881.patch.0f3096d03925@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.patch.0f3096d03925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612903988
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -326,8 +326,11 @@ mapAliases ({
>    kodiGBM = kodi-gbm;
>    kodiPlain = kodi;
>    kodiPlainWayland = kodi-wayland;
> -  julia_07 = throw "julia_07 is deprecated in favor of julia_10 LTS"; # added 2020-09-15
> -  julia_11 = throw "julia_11 is deprecated in favor of latest Julia version"; # added 2020-09-15
> +  julia_07 = throw "julia_07 has been deprecated in favor of the latest LTS version"; # added 2020-09-15
> +  julia_1 = throw "julia_1 has been deprecated in favor of julia-stable and julia-lts as it was ambiguous"; # added 2021-03-13

```suggestion
  julia_1 = throw "julia_1 has been deprecated in favor of julia_10 as it was ambiguous"; # added 2021-03-13
```
