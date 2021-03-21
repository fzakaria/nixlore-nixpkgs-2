From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update: 6.3 -> 6.4
Date: Sun, 21 Mar 2021 18:34:48 +0000
Message-ID: <117120.rc598319612@nixpkgs.nixlore.dev>
In-Reply-To: <117120.rc598310079@nixpkgs.nixlore.dev>
References: <117120@nixpkgs.nixlore.dev> <117120.rc598310079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117120#discussion_r598319612
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/default.nix b/pkgs/misc/emulators/wine/default.nix
> @@ -44,7 +44,7 @@
>    sdlSupport ? false,
>    faudioSupport ? false,
>    vkd3dSupport ? false,
> -  mingwSupport ? false,
> +  mingwSupport ? wineRelease != "stable",

Ah, thanks. And I think indeed you are right, I've seen mingw things pop up in my recent builds.
In that case I don't think anything actually changes compared to my earlier attempt, so LGTM then.
