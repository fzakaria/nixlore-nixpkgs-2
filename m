From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Sun, 07 Nov 2021 01:11:03 +0000
Message-ID: <141583.rc744187114@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r744187114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "preload";
> +  version = "0.6.4";
> +
> +  src = fetchurl {
> +    url = "http://downloads.sourceforge.net/sourceforge/preload/${pname}-${version}.tar.gz";

```suggestion
    url = "mirro://sourceforge/preload/preload-${version}.tar.gz";
```
