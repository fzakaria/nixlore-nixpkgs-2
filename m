From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e16: 1.0.24 -> 1.0.25
Date: Wed, 15 Jun 2022 01:03:59 +0000
Message-ID: <177588.rc897435316@nixpkgs.nixlore.dev>
In-Reply-To: <177588.patch.5b4de3cf2d8e@nixpkgs.nixlore.dev>
References: <177588@nixpkgs.nixlore.dev> <177588.patch.5b4de3cf2d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177588#discussion_r897435316
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/e16/default.nix b/pkgs/applications/window-managers/e16/default.nix
> @@ -16,15 +16,16 @@
> [...]
>    pname = "e16";
> -  version = "1.0.24";
> +  version = "1.0.25";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/enlightenment/e16-${version}.tar.xz";
> -    sha256 = "1anmwfjyynwl0ylkyksa7bnsqzf58l1yccjzp3kbwq6nw1gs7dbv";
> +    sha256 = "rUtDaBa4vvC3gO7QSkFrphWuVOmbtkH+pRujQDaUOek=";

```suggestion
    hash = "sha256-rUtDaBa4vvC3gO7QSkFrphWuVOmbtkH+pRujQDaUOek=";
```
