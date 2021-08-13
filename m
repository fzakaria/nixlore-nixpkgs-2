From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfc: 1.7.1 -> 1.8.0
Date: Fri, 13 Aug 2021 23:47:23 +0000
Message-ID: <133805.rc688829163@nixpkgs.nixlore.dev>
In-Reply-To: <133805.patch.02b012bbec19@nixpkgs.nixlore.dev>
References: <133805@nixpkgs.nixlore.dev> <133805.patch.02b012bbec19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133805#discussion_r688829163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfc/default.nix b/pkgs/development/libraries/libnfc/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "libnfc";
> -  version = "1.7.1";
> +  version = "1.8.0";
>  
>    src = fetchurl {
> -    url = "http://dl.bintray.com/nfc-tools/sources/libnfc-1.7.1.tar.bz2";
> -    sha256 = "0wj0iwwcpmpalyk61aa7yc6i4p9hgdajkrgnlswgk0vnwbc78pll";
> +    url = "https://github.com/nfc-tools/libnfc/releases/download/libnfc-1.8.0/libnfc-1.8.0.tar.bz2";

```suggestion
    url = "https://github.com/nfc-tools/libnfc/releases/download/libnfc-${version}/libnfc-${version}.tar.bz2";
```
