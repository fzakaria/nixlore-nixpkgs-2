From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig_210: remove
Date: Sat, 11 Jul 2020 12:37:00 +0000
Message-ID: <92919.rc453191041@nixpkgs.nixlore.dev>
In-Reply-To: <92919.patch.99f41189cfcd@nixpkgs.nixlore.dev>
References: <92919@nixpkgs.nixlore.dev> <92919.patch.99f41189cfcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92919#discussion_r453191041
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -149,6 +149,7 @@ mapAliases ({
>      fontconfig-ultimate has been removed. The repository has been archived upstream and activity has ceased for several years.
>      https://github.com/bohoomil/fontconfig-ultimate/issues/171.
>    '';
> +  fontconfig_210 = throw "fontconfig 2.10.x hasn't had a relase in years, is nowhere used inside nixpkgs and vulnerable to CVE-2016-5384"; # 2020-07-11

```suggestion
  fontconfig_210 = throw "fontconfig 2.10.x hasn't had a release in years, is nowhere used inside nixpkgs and vulnerable to CVE-2016-5384"; # 2020-07-11
```
