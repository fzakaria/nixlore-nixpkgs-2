From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Reorganize windowmaker dockapps
Date: Sat, 07 Nov 2020 03:27:07 +0000
Message-ID: <103050.rc519090040@nixpkgs.nixlore.dev>
In-Reply-To: <103050.patch.46bc1e2f8678@nixpkgs.nixlore.dev>
References: <103050@nixpkgs.nixlore.dev> <103050.patch.46bc1e2f8678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103050#discussion_r519090040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix b/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix
> @@ -1,20 +1,22 @@
> [...]
> +  pname = "wmsystemtray";
> +  version = "1.4";
> +
>    src = fetchurl {
> -     url = "mirror://sourceforge/project/wmsystemtray/wmsystemtray/wmsystemtray-1.4.tar.gz";
> -     sha256 = "8edef43691e9fff071000e29166c7c1ad420c0956e9068151061e881c8ac97e9";
> +    url = "mirror://sourceforge/project/${pname}/${pname}/${pname}-${version}.tar.gz";
> +     sha256 = "sha256-jt70NpHp//BxAA4pFmx8GtQgwJVukGgVEGHogcisl+k=";

```suggestion
    url = "mirror://sourceforge/project/${pname}/${pname}/${pname}-${version}.tar.gz";
    sha256 = "jt70NpHp//BxAA4pFmx8GtQgwJVukGgVEGHogcisl+k=";
```
